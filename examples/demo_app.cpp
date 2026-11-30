/**
 * @file demo_app.cpp
 * @brief Interactive demo application for Phone Projection Middleware
 */

#include "core/interfaces.hpp"
#include "core/auth_manager.hpp"
#include "common/common.hpp"
#include "command_parser.hpp"
#include <iostream>
#include <thread>
#include <chrono>
#include <atomic>
#include <mutex>
#include <condition_variable>
#include <queue>
#include <string>
#include <optional>
#include <vector>
#include <csignal>

using namespace phone_projection;
using namespace phone_projection::core;
using namespace phone_projection::examples;

// ============================================================================
// Thread-safe output handler for async events
// ============================================================================

class AsyncOutput {
public:
    struct Line {
        std::string text;
        bool is_prompt = false;
    };

    void print(const std::string& text) {
        std::lock_guard<std::mutex> lock(mutex_);
        queue_.push(Line{text, false});
        cv_.notify_one();
    }

    void print_prompt() {
        std::lock_guard<std::mutex> lock(mutex_);
        queue_.push(Line{"pp> ", true});
        cv_.notify_one();
    }

    void run() {
        while (running_) {
            Line line;
            {
                std::unique_lock<std::mutex> lock(mutex_);
                cv_.wait(lock, [this] { return !queue_.empty() || !running_; });
                if (!running_ && queue_.empty()) break;
                line = queue_.front();
                queue_.pop();
            }
            if (line.is_prompt) {
                std::cout << line.text << std::flush;
            } else {
                // If we're in the middle of a prompt, move to new line first
                std::cout << "\n" << line.text << "\n";
                std::cout << "pp> " << std::flush;
            }
        }
    }

    void stop() {
        running_ = false;
        cv_.notify_one();
    }

private:
    std::queue<Line> queue_;
    std::mutex mutex_;
    std::condition_variable cv_;
    std::atomic<bool> running_{true};
};

// ============================================================================
// Demo Controller - thin layer between parser and middleware
// ============================================================================

class DemoController {
public:
    DemoController(std::unique_ptr<IProjectionMiddleware> middleware, AsyncOutput& output)
        : middleware_(std::move(middleware)), output_(output), session_connected_(false) {}

    bool initialize() {
        auto result = middleware_->lifecycle_manager()->initialize();
        if (result.is_error()) {
            output_.print("[error] Failed to initialize middleware: " + result.error().message());
            return false;
        }

        // Load adapter based on target
        if (target_name_ != "default" && target_name_ != "android_auto") {
            auto load_result = middleware_->lifecycle_manager()->load_adapter(target_name_);
            if (load_result.is_error()) {
                output_.print("[error] Failed to load adapter '" + target_name_ + "': " + load_result.error().message());
                return false;
            }
            // Set as active adapter
            auto set_result = middleware_->lifecycle_manager()->set_active_adapter(target_name_);
            if (set_result.is_error()) {
                output_.print("[error] Failed to set active adapter: " + set_result.error().message());
                return false;
            }
            output_.print("[info] Loaded adapter: " + target_name_);
        } else if (target_name_ == "android_auto") {
            // Android Auto is auto-loaded
            output_.print("[info] Using default adapter: android_auto");
        }

        setup_event_handlers();
        setup_default_config();
        return true;
    }

    void shutdown() {
        if (session_id_.has_value()) {
            disconnect_session_internal(true);
        }
        middleware_->lifecycle_manager()->shutdown();
    }

    // Command handlers
    ParsedCommand handle_start_session(const ParsedCommand& cmd) {
        std::string transport_display = (transport_ == "bluetooth") ? "Bluetooth (RFCOMM)" : "USB (AOA 2.0)";
        PP_LOG_INFO("[{}][Session] Command: start_session, vehicle={}, screen={}x{}, transport={}",
                    target_name_, "BMW", 1280, 720, transport_display);
        PP_LOG_DEBUG("[{}][Session] Profile caps: touch=1 rotary=1 keyboard=1 voice=1 video=1920x1080 audio=1 nav=1 codecs=H264,VP8,VP9 templates=Nav,Media,List,Grid,Msg,SignIn,LongMsg,Pane,Search",
                    target_name_);

        if (session_id_.has_value()) {
            PP_LOG_WARN("[{}][Session] Session already active: {}", target_name_, *session_id_);
            return make_error(cmd, "Session already active: " + *session_id_ + ". Use 'disconnect session' first.");
        }

        auto profile = get_active_profile();
        PP_LOG_INFO("[{}][Session] State: Idle -> Discovering (scanning for device)", target_name_);
        PP_LOG_DEBUG("[{}][Session] Discovering: transport={}, vehicle_id={}, head_unit={}",
                    target_name_, transport_, profile.vehicle_id, profile.head_unit_model);

        auto session_result = middleware_->create_and_connect_session(profile);
        if (session_result.is_error()) {
            PP_LOG_ERROR("[{}][Session] Failed to create session: {}", target_name_, session_result.error().message());
            return make_error(cmd, "Failed to create session: " + session_result.error().message());
        }

        session_id_ = session_result.value();
        session_connected_ = false;
        session_error_ = false;  // Reset error state on new session
        audio_held_ = false;
        video_held_ = false;
        audio_token_.reset();
        video_token_.reset();

        PP_LOG_INFO("[{}][Session] Session created: {}", target_name_, *session_id_);

        // AOA Handshake Visualization (simulation only)
        if (target_name_ == "android_auto") {
            std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";
            PP_LOG_INFO("[{}][Session] State: Discovering -> Connecting (transport={})", target_name_, transport_display);
            PP_LOG_INFO("{} GET_PROTOCOL request sent (VID=0x18D1, PID=0x2D00)", prefix);
            PP_LOG_INFO("{} SEND_STRING: manufacturer=\"Generic\", model=\"IVI System\", version=\"1.0\"", prefix);
            PP_LOG_INFO("{} START_ACCESSORY", prefix);
            PP_LOG_INFO("{} Bulk endpoints opened", prefix);
        } else {
            PP_LOG_INFO("[{}][Session] State: Discovering -> Connecting (transport={})", target_name_, transport_display);
        }

        // Wait for connection to complete
        wait_for_connection();

        if (session_connected_) {
            PP_LOG_INFO("[{}][Session] State: Connecting -> Connected -> Authenticating (method=PIN)", target_name_);
            PP_LOG_DEBUG("[{}][Session] Authenticating: PIN=1234, async_thread_started=1", target_name_);

            // Wait for authentication to complete
            wait_for_authentication();
        } else {
            PP_LOG_ERROR("[{}][Session] Connection failed or timed out", target_name_);
            session_id_.reset();
        }

        return make_success(cmd);
    }

    ParsedCommand handle_disconnect_session(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Session] Command: stop_session", target_name_);

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Session] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        return disconnect_session_internal(false);
    }

    ParsedCommand handle_render_video(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Video] Command: render_video, session={}", target_name_, session_id_.value_or("none"));

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Video] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (session_error_) {
            PP_LOG_WARN("[{}][Video] Session in error state", target_name_);
            return make_error(cmd, "Session is in error state. Use 'disconnect session' to reset.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Video] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }
        if (video_held_) {
            PP_LOG_WARN("[{}][Video] Video already rendering", target_name_);
            return make_error(cmd, "Video already rendering. Use 'disconnect video' first.");
        }

        PP_LOG_DEBUG("[{}][Video] Requesting VideoSurface resource for session: {}", target_name_, *session_id_);
        auto result = middleware_->request_resource(IResourceManager::ResourceType::VideoSurface, *session_id_);
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Video] Failed to request video surface: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to request video surface: " + result.error().message());
        }

        // Check if resource was actually granted
        auto grant = result.value();
        PP_LOG_DEBUG("[{}][Video] ResourceGrant: granted={}, token={}, timeout_ms={}",
                    target_name_, grant.granted, grant.token, grant.timeout.count());
        if (!grant.granted) {
            PP_LOG_WARN("[{}][Video] Video surface not granted (no available resources)", target_name_);
            return make_error(cmd, "Video surface not granted (no available resources)");
        }

        video_held_ = true;
        video_token_ = grant.token;
        PP_LOG_INFO("[{}][Video] Video surface granted (token: {})", target_name_, video_token_.value());
        output_.print("[event] Video surface granted (token: " + video_token_.value() + ")");

        // Render a video template
        std::string video_template = R"({
            "template": "VideoTemplate",
            "title": "Video Playback",
            "source": "http://example.com/video.mp4",
            "controls": ["play", "pause", "seek"]
        })";
        PP_LOG_DEBUG("[{}][Video] Rendering VideoTemplate payload: source=http://example.com/video.mp4, controls=play/pause/seek", target_name_);
        auto render_result = middleware_->render_template(IUiRenderer::TemplateType::Custom, video_template);
        if (render_result.is_error()) {
            PP_LOG_WARN("[{}][Video] Failed to render video template: {}", target_name_, render_result.error().message());
            output_.print("[warn] Failed to render video template: " + render_result.error().message());
        } else {
            PP_LOG_INFO("[{}][Video] Video template rendered (target={}, session_state={})",
                        target_name_, target_name_, session_connected_ ? "Connected" : "Disconnected");
            output_.print("[event] Video template rendered");
            messages_sent_++;
            bytes_sent_ += video_template.size();
        }

        // Smart Cluster specific message
        if (target_name_ == "smart_cluster") {
            PP_LOG_INFO("[SmartCluster][Video] Video rendering started on cluster screen 480x320");
            output_.print("[event] Video rendering started on cluster screen 480x320");
        } else if (target_name_ == "ivi") {
            PP_LOG_INFO("[IVI][Video] Video rendering started on IVI main screen 1280x720");
        }

        // Protocol message display (simulation)
        if (target_name_ == "android_auto") {
            std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";
            PP_LOG_INFO("{} VIDEO_FRAME sent (size={} bytes)", prefix, video_template.size());
        }

        return make_success(cmd);
    }

    ParsedCommand handle_render_audio(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Audio] Command: render_audio, session={}", target_name_, session_id_.value_or("none"));

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Audio] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (session_error_) {
            PP_LOG_WARN("[{}][Audio] Session in error state", target_name_);
            return make_error(cmd, "Session is in error state. Use 'disconnect session' to reset.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Audio] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }
        if (audio_held_) {
            PP_LOG_WARN("[{}][Audio] Audio already rendering", target_name_);
            return make_error(cmd, "Audio already rendering. Use 'disconnect audio' first.");
        }

        PP_LOG_DEBUG("[{}][Audio] Requesting AudioFocus resource for session: {}", target_name_, *session_id_);
        auto result = middleware_->request_resource(IResourceManager::ResourceType::AudioFocus, *session_id_);
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Audio] Failed to request audio focus: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to request audio focus: " + result.error().message());
        }

        // Check if resource was actually granted (not denied due to capability)
        auto grant = result.value();
        PP_LOG_DEBUG("[{}][Audio] ResourceGrant: granted={}, token={}, timeout_ms={}",
                    target_name_, grant.granted, grant.token, grant.timeout.count());
        if (!grant.granted) {
            if (target_name_ == "smart_cluster") {
                PP_LOG_WARN("[SmartCluster][Audio] Audio focus DENIED (capability not supported for cluster)");
                return make_error(cmd, "Audio capability not supported for cluster");
            }
            PP_LOG_WARN("[{}][Audio] Audio focus not granted (no available resources)", target_name_);
            return make_error(cmd, "Audio focus not granted (no available resources)");
        }

        audio_held_ = true;
        audio_token_ = grant.token;
        PP_LOG_INFO("[{}][Audio] Audio focus granted (token: {})", target_name_, audio_token_.value());
        output_.print("[event] Audio focus granted (token: " + audio_token_.value() + ")");

        if (target_name_ == "ivi") {
            PP_LOG_DEBUG("[IVI][Audio] Audio parameters: sample_rate=48000, channels=2, format=PCM, zone=main", target_name_);
        }

        // Simulate audio template for metrics
        std::string audio_template = R"({
            "template": "AudioTemplate",
            "title": "Audio Focus",
            "sample_rate": 48000,
            "channels": 2
        })";
        messages_sent_++;
        bytes_sent_ += audio_template.size();

        // Protocol message display (simulation)
        if (target_name_ == "android_auto") {
            std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";
            PP_LOG_INFO("{} AUDIO_FRAME sent (size={} bytes)", prefix, audio_template.size());
        }

        return make_success(cmd);
    }

    ParsedCommand handle_disconnect_video(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Video] Command: disconnect_video, session={}", target_name_, session_id_.value_or("none"));

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Video] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (!video_held_) {
            PP_LOG_WARN("[{}][Video] Video not currently rendering", target_name_);
            return make_error(cmd, "Video not currently rendering.");
        }
        if (!video_token_.has_value()) {
            PP_LOG_WARN("[{}][Video] No video token available", target_name_);
            return make_error(cmd, "No video token available.");
        }

        PP_LOG_DEBUG("[{}][Video] Releasing video token: {}", target_name_, video_token_.value());
        auto result = middleware_->release_resource(video_token_.value());
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Video] Failed to release video surface: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to release video surface: " + result.error().message());
        }

        video_held_ = false;
        video_token_.reset();
        PP_LOG_INFO("[{}][Video] Video surface released (session_state={})", target_name_, session_connected_ ? "Connected" : "Disconnected");
        output_.print("[event] Video surface released");

        return make_success(cmd);
    }

    ParsedCommand handle_disconnect_audio(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Audio] Command: disconnect_audio, session={}", target_name_, session_id_.value_or("none"));

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Audio] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (!audio_held_) {
            PP_LOG_WARN("[{}][Audio] Audio not currently rendering", target_name_);
            return make_error(cmd, "Audio not currently rendering.");
        }
        if (!audio_token_.has_value()) {
            PP_LOG_WARN("[{}][Audio] No audio token available", target_name_);
            return make_error(cmd, "No audio token available.");
        }

        PP_LOG_DEBUG("[{}][Audio] Releasing audio token: {}", target_name_, audio_token_.value());
        auto result = middleware_->release_resource(audio_token_.value());
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Audio] Failed to release audio focus: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to release audio focus: " + result.error().message());
        }

        audio_held_ = false;
        audio_token_.reset();
        PP_LOG_INFO("[{}][Audio] Audio focus released (session_state={})", target_name_, session_connected_ ? "Connected" : "Disconnected");
        output_.print("[event] Audio focus released");

        return make_success(cmd);
    }

    ParsedCommand handle_send_nav(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Nav] Command: send_nav, session={}, session_state={}",
                    target_name_, session_id_.value_or("none"), session_connected_ ? "Connected" : "Disconnected");

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Nav] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (session_error_) {
            PP_LOG_WARN("[{}][Nav] Session in error state", target_name_);
            return make_error(cmd, "Session is in error state. Use 'disconnect session' to reset.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Nav] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }

        std::string nav_template = R"({
            "template": "NavigationTemplate",
            "title": "Navigation",
            "destination": "Home",
            "eta": "15 min",
            "distance": "8.2 km",
            "maneuver": "Turn right in 200m",
            "actions": ["mute", "overview", "cancel"]
        })";

        PP_LOG_INFO("[{}][Nav] send_nav: destination=Home, ETA=15 min, next_maneuver=\"Turn right in 200m\"", target_name_);
        PP_LOG_DEBUG("[{}][Nav] Template type: NavigationTemplate, target: {} ({}), payload: destination=Home ETA=15min maneuver=\"Turn right in 200m\"",
                    target_name_, target_name_, (target_name_ == "smart_cluster" ? "cluster_480x320" : "ivi_1280x720"));

        auto result = middleware_->render_template(IUiRenderer::TemplateType::NavigationTemplate, nav_template);
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Nav] Failed to send navigation: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to send navigation: " + result.error().message());
        }

        PP_LOG_DEBUG("[{}][Nav] Render done: template_callback fired, event published to EventRouter", target_name_);
        output_.print("[event] Navigation template sent");
        messages_sent_++;
        bytes_sent_ += nav_template.size();

        // Protocol message display (simulation)
        if (target_name_ == "android_auto") {
            std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";
            PP_LOG_INFO("{} CONTROL_CMD sent (NavigationTemplate, size={} bytes)", prefix, nav_template.size());
        }

        return make_success(cmd);
    }

    ParsedCommand handle_send_media(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Media] Command: send_media, session={}, session_state={}",
                    target_name_, session_id_.value_or("none"), session_connected_ ? "Connected" : "Disconnected");

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Media] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (session_error_) {
            PP_LOG_WARN("[{}][Media] Session in error state", target_name_);
            return make_error(cmd, "Session is in error state. Use 'disconnect session' to reset.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Media] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }

        std::string media_template = R"({
            "template": "MediaTemplate",
            "title": "Now Playing",
            "artist": "Demo Artist",
            "album": "Demo Album",
            "duration": 180,
            "position": 45,
            "actions": ["play", "pause", "next", "previous"]
        })";

        PP_LOG_INFO("[{}][Media] send_media: track=\"Demo Artist - Demo Album\", album=Demo Album, state=Playing, position=45s/180s", target_name_);
        PP_LOG_DEBUG("[{}][Media] Template type: MediaTemplate, target: {} ({}), payload: artist=Demo Artist album=Demo Album duration=180 position=45",
                    target_name_, target_name_, (target_name_ == "smart_cluster" ? "cluster_480x320" : "ivi_1280x720"));

        auto result = middleware_->render_template(IUiRenderer::TemplateType::MediaTemplate, media_template);
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Media] Failed to send media: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to send media: " + result.error().message());
        }

        PP_LOG_DEBUG("[{}][Media] Render done: template_callback fired, event published to EventRouter", target_name_);
        output_.print("[event] Media template sent");
        messages_sent_++;
        bytes_sent_ += media_template.size();

        // Protocol message display (simulation)
        if (target_name_ == "android_auto") {
            std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";
            PP_LOG_INFO("{} CONTROL_CMD sent (MediaTemplate, size={} bytes)", prefix, media_template.size());
        }

        return make_success(cmd);
    }

    ParsedCommand handle_send_input(const ParsedCommand& cmd) {
        if (!session_id_.has_value()) {
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (session_error_) {
            return make_error(cmd, "Session is in error state. Use 'disconnect session' to reset.");
        }
        if (!session_connected_) {
            return make_error(cmd, "Session not connected.");
        }

        // Simulate touch down
        TouchEvent touch_down(TouchEvent::Action::Down, 0.5f, 0.5f, *session_id_);
        auto result = middleware_->simulate_input_event(*session_id_, touch_down);
        if (result.is_error()) {
            return make_error(cmd, "Failed to send touch down: " + result.error().message());
        }

        // Simulate touch up
        TouchEvent touch_up(TouchEvent::Action::Up, 0.5f, 0.5f, *session_id_);
        result = middleware_->simulate_input_event(*session_id_, touch_up);
        if (result.is_error()) {
            return make_error(cmd, "Failed to send touch up: " + result.error().message());
        }

        // Simulate rotary
        RotaryEvent rotary(RotaryEvent::Action::Clockwise, 3, *session_id_);
        result = middleware_->simulate_input_event(*session_id_, rotary);
        if (result.is_error()) {
            return make_error(cmd, "Failed to send rotary: " + result.error().message());
        }

        // Simulate voice
        VoiceEvent voice("Navigate home", 0.95f, true, *session_id_);
        result = middleware_->simulate_input_event(*session_id_, voice);
        if (result.is_error()) {
            return make_error(cmd, "Failed to send voice: " + result.error().message());
        }

        // Simulate key press (Enter = 66)
        KeyEvent key_press(KeyEvent::Action::Press, 66, *session_id_);
        result = middleware_->simulate_input_event(*session_id_, key_press);
        if (result.is_error()) {
            return make_error(cmd, "Failed to send key press: " + result.error().message());
        }

        KeyEvent key_release(KeyEvent::Action::Release, 66, *session_id_);
        result = middleware_->simulate_input_event(*session_id_, key_release);
        if (result.is_error()) {
            return make_error(cmd, "Failed to send key release: " + result.error().message());
        }

        output_.print("[event] Input events sent (touch, rotary, voice, key)");
        messages_sent_ += 6;  // touch_down, touch_up, rotary, voice, key_press, key_release
        bytes_sent_ += 200;   // approximate

        // Protocol message display (simulation)
        if (target_name_ == "android_auto") {
            std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";
            PP_LOG_INFO("{} INPUT_EVENT sent (touch, rotary, voice, key)", prefix);
        }

        return make_success(cmd);
    }

    ParsedCommand handle_status(const ParsedCommand& cmd) {
        if (!session_id_.has_value()) {
            output_.print("[info] No active session");
            output_.print("[info] Target: " + get_target_name());
            std::string transport_display = (transport_ == "bluetooth") ? "Bluetooth (RFCOMM)" : "USB (AOA 2.0)";
            output_.print("[info] Transport: " + transport_display);
            return make_success(cmd);
        }

        auto state_result = middleware_->session_manager()->get_session_state(*session_id_);
        std::string state_str = "Unknown";
        if (state_result.is_ok()) {
            switch (state_result.value()) {
                case SessionState::Idle: state_str = "Idle"; break;
                case SessionState::Discovering: state_str = "Discovering"; break;
                case SessionState::Connecting: state_str = "Connecting"; break;
                case SessionState::Connected: state_str = "Connected"; break;
                case SessionState::Authenticating: state_str = "Authenticating"; break;
                case SessionState::Ready: state_str = "Ready"; break;
                case SessionState::Projecting: state_str = "Projecting"; break;
                case SessionState::Disconnecting: state_str = "Disconnecting"; break;
                case SessionState::Error: state_str = "Error"; break;
            }
        }

        // Get negotiated capabilities
        auto caps_result = middleware_->session_manager()->get_capabilities(*session_id_);
        core::Capabilities negotiated_caps;
        if (caps_result.is_ok()) {
            negotiated_caps = caps_result.value();
        }

        // Get vehicle profile capabilities
        auto profile_result = middleware_->config_manager()->get_active_profile();
        core::Capabilities vehicle_caps;
        if (profile_result.is_ok()) {
            vehicle_caps = profile_result.value().capabilities;
        }

        std::string transport_display = (transport_ == "bluetooth") ? "Bluetooth (RFCOMM)" : "USB (AOA 2.0)";

        output_.print("[info] Session ID: " + *session_id_);
        output_.print("[info] Session State: " + state_str);
        output_.print("[info] Audio Focus: " + std::string(audio_held_ ? "HELD" : "Free"));
        output_.print("[info] Video Surface: " + std::string(video_held_ ? "HELD" : "Free"));
        output_.print("[info] Target: " + get_target_name());
        output_.print("[info] Transport: " + transport_display);

        // Capabilities comparison: Vehicle Profile vs Negotiated (Phone)
        output_.print("[info] === CAPABILITIES ===");
        output_.print("[info] Vehicle Profile:        Negotiated (Phone):");
        output_.print("[info]   max_video: " + std::to_string(vehicle_caps.max_video_width) + "x" + std::to_string(vehicle_caps.max_video_height) +
                      "     max_video: " + std::to_string(negotiated_caps.max_video_width) + "x" + std::to_string(negotiated_caps.max_video_height));

        // Build codec strings manually since fmt::join may not be available
        std::string vehicle_codecs;
        for (size_t i = 0; i < vehicle_caps.supported_codecs.size(); ++i) {
            if (i > 0) vehicle_codecs += ",";
            vehicle_codecs += vehicle_caps.supported_codecs[i];
        }
        std::string negotiated_codecs;
        for (size_t i = 0; i < negotiated_caps.supported_codecs.size(); ++i) {
            if (i > 0) negotiated_codecs += ",";
            negotiated_codecs += negotiated_caps.supported_codecs[i];
        }
        output_.print("[info]   codecs: " + vehicle_codecs + "     codecs: " + negotiated_codecs);

        output_.print("[info]   templates: " + std::to_string(vehicle_caps.supported_templates.size()) + " types       templates: " + std::to_string(negotiated_caps.supported_templates.size()) + " types");
        output_.print("[info]   audio: " + std::string(vehicle_caps.supports_audio ? "yes" : "no") + "               audio: " + std::string(negotiated_caps.supports_audio ? "yes" : "no"));
        output_.print("[info]   nav: " + std::string(vehicle_caps.supports_navigation ? "yes" : "no") + "               nav: " + std::string(negotiated_caps.supports_navigation ? "yes" : "no"));

        // Message Queue Metrics (simulation)
        output_.print("[info] === MESSAGE QUEUE ===");
        output_.print("[info]   sent=" + std::to_string(messages_sent_.load()) + " recv=" + std::to_string(messages_received_.load()) +
                      " bytes_sent=" + std::to_string(bytes_sent_.load() / 1024) + "KB bytes_recv=" + std::to_string(bytes_received_.load() / 1024) + "KB");

        return make_success(cmd);
    }

    ParsedCommand handle_set_log_level(const ParsedCommand& cmd) {
        if (cmd.args.empty()) {
            return make_error(cmd, "Usage: log level <debug|info|warn|error>");
        }
        std::string level = cmd.args[0];
        common::LogLevel ll = common::LogLevel::Warn;
        if (level == "debug") ll = common::LogLevel::Debug;
        else if (level == "info") ll = common::LogLevel::Info;
        else if (level == "warn") ll = common::LogLevel::Warn;
        else if (level == "error") ll = common::LogLevel::Error;

        common::Logger::instance().set_level(ll);
        output_.print("[info] Log level set to " + level);
        return make_success(cmd);
    }

    ParsedCommand handle_help(const ParsedCommand& cmd) {
        output_.print(get_help_text());
        return make_success(cmd);
    }

    ParsedCommand handle_quit(const ParsedCommand& cmd) {
        should_quit_ = true;
        return make_success(cmd);
    }

    // Failure simulation handlers
    ParsedCommand handle_simulate_connection_failure(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Failure] Command: simulate connection_failure", target_name_);

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Failure] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Failure] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }

        auto result = middleware_->simulate_connection_failure(ErrorCode::ConnectionFailed);
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Failure] Failed to simulate connection failure: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to simulate connection failure: " + result.error().message());
        }

        PP_LOG_INFO("[{}][Failure] Connection failure simulated", target_name_);
        output_.print("[event] Connection failure simulated (ConnectionFailed)");
        return make_success(cmd);
    }

    ParsedCommand handle_simulate_link_loss(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Failure] Command: simulate link_loss", target_name_);

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Failure] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Failure] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }

        auto result = middleware_->simulate_link_loss();
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Failure] Failed to simulate link loss: {}", target_name_, result.error().message());
            return make_error(cmd, "Failed to simulate link loss: " + result.error().message());
        }

        PP_LOG_INFO("[{}][Failure] Link loss simulated", target_name_);
        output_.print("[event] Link loss simulated (ConnectionLost)");
        return make_success(cmd);
    }

    ParsedCommand handle_simulate_auth_failure(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Failure] Command: simulate auth_failure", target_name_);

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Failure] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }
        if (!session_connected_) {
            PP_LOG_WARN("[{}][Failure] Session not connected", target_name_);
            return make_error(cmd, "Session not connected.");
        }

        // Get auth manager and simulate auth failure for current session
        auto* auth_mgr = middleware_->auth_manager();
        if (!auth_mgr) {
            PP_LOG_ERROR("[{}][Failure] Auth manager not available", target_name_);
            return make_error(cmd, "Auth manager not available");
        }

        AuthResult result;
        result.success = false;
        result.state = AuthState::AuthFailed;
        result.error_message = "Simulated authentication failure";

        auto sim_result = auth_mgr->simulate_auth_result(*session_id_, result);
        if (sim_result.is_error()) {
            PP_LOG_ERROR("[{}][Failure] Failed to simulate auth failure: {}", target_name_, sim_result.error().message());
            return make_error(cmd, "Failed to simulate auth failure: " + sim_result.error().message());
        }

        PP_LOG_INFO("[{}][Failure] Auth failure simulated", target_name_);
        output_.print("[event] Authentication failure simulated");
        return make_success(cmd);
    }

    ParsedCommand handle_simulate_reconnection(const ParsedCommand& cmd) {
        PP_LOG_INFO("[{}][Failure] Command: simulate reconnection", target_name_);

        if (!session_id_.has_value()) {
            PP_LOG_WARN("[{}][Failure] No active session", target_name_);
            return make_error(cmd, "No active session. Type 'start session' first.");
        }

        // Allow reconnection if session is connected OR in error state (session exists but disconnected)
        if (!session_connected_ && !session_error_) {
            PP_LOG_WARN("[{}][Failure] Session not connected and not in error state", target_name_);
            return make_error(cmd, "Session not connected.");
        }

        // Get config values for reconnection (simulation)
        int max_attempts = 3;
        int base_delay_ms = 2000;

        // Try to get from config if available (get_platform_config takes platform and key)
        if (target_name_ == "android_auto") {
            auto attempts_result = middleware_->config_manager()->get_platform_config("android_auto", "max_reconnect_attempts");
            if (attempts_result.is_ok()) {
                max_attempts = std::stoi(attempts_result.value());
            }
            auto delay_result = middleware_->config_manager()->get_platform_config("android_auto", "reconnect_delay_ms");
            if (delay_result.is_ok()) {
                base_delay_ms = std::stoi(delay_result.value());
            }
        }

        std::string prefix = (transport_ == "bluetooth") ? "[BT]" : "[USB]";

        // Call middleware reconnect - it handles Error state internally
        auto result = middleware_->session_manager()->reconnect(*session_id_);
        if (result.is_error()) {
            PP_LOG_ERROR("[{}][Failure] Reconnect failed: {}", target_name_, result.error().message());
            return make_error(cmd, "Reconnect failed: " + result.error().message());
        }

        PP_LOG_INFO("{} Reconnection initiated", prefix);
        output_.print("[event] Reconnection initiated");

        // Simulate reconnection with exponential backoff (visual feedback)
        for (int attempt = 1; attempt <= max_attempts; ++attempt) {
            int delay_ms = base_delay_ms * (1 << (attempt - 1));  // exponential backoff
            PP_LOG_INFO("{} Reconnection attempt {}/{} (delay: {}ms)", prefix, attempt, max_attempts, delay_ms);
            output_.print("[event] Reconnection attempt " + std::to_string(attempt) + "/" + std::to_string(max_attempts) + " (delay: " + std::to_string(delay_ms) + "ms)");

            // Simulate delay (shortened for demo)
            std::this_thread::sleep_for(std::chrono::milliseconds(100));
        }

        PP_LOG_INFO("{} Reconnection successful - session restored", prefix);
        output_.print("[event] Reconnection successful - session restored");
        return make_success(cmd);
    }

    bool should_quit() const { return should_quit_; }

    void set_log_level(common::LogLevel level) {
        common::Logger::instance().set_level(level);
    }

    void set_target(const std::string& target) {
        target_name_ = target;
    }

    void set_transport(const std::string& transport) {
        transport_ = transport;
    }

    std::string get_help_text() const {
        return parser_.get_help_text();
    }

    ParsedCommand parse_command(const std::string& line) {
        return parser_.parse(line);
    }

private:
    std::unique_ptr<IProjectionMiddleware> middleware_;
    AsyncOutput& output_;
    CommandParser parser_;

    std::optional<std::string> session_id_;
    std::optional<std::string> audio_token_;
    std::optional<std::string> video_token_;
    std::atomic<bool> session_connected_{false};
    std::atomic<bool> session_error_{false};  // Track if session entered error state
    std::atomic<bool> audio_held_{false};
    std::atomic<bool> video_held_{false};
    std::atomic<bool> should_quit_{false};
    std::string target_name_ = "default";
    std::string transport_ = "usb";  // usb or bluetooth

    // Message queue metrics (simulation)
    std::atomic<uint32_t> messages_sent_{0};
    std::atomic<uint32_t> messages_received_{0};
    std::atomic<uint64_t> bytes_sent_{0};
    std::atomic<uint64_t> bytes_received_{0};

    // For waiting on connection
    std::mutex conn_mutex_;
    std::condition_variable conn_cv_;
    bool connection_completed_ = false;
    bool connection_failed_ = false;

    // For waiting on authentication
    std::mutex auth_mutex_;
    std::condition_variable auth_cv_;
    bool authentication_completed_ = false;
    bool authentication_failed_ = false;

    void setup_default_config() {
        VehicleProfile profile;
        profile.vehicle_id = "Gitesh's_car";
        profile.make = "Generic";
        profile.model = "IVI System";
        profile.year = "2024";
        profile.head_unit_model = "HU-2024";
        profile.head_unit_firmware = "1.0.0";
        profile.preferred_transport = "usb";
        profile.screen_width = 1280;
        profile.screen_height = 720;
        profile.pixel_density = 1.5f;
        profile.capabilities.supports_touch = true;
        profile.capabilities.supports_rotary = true;
        profile.capabilities.supports_keyboard = true;
        profile.capabilities.supports_voice = true;
        profile.capabilities.supports_video = true;
        profile.capabilities.supports_audio = true;
        profile.capabilities.supports_navigation = true;
        profile.capabilities.max_video_width = 1920;
        profile.capabilities.max_video_height = 1080;
        profile.capabilities.supported_codecs = {"H264", "VP8", "VP9"};
        profile.capabilities.supported_templates = {
            "NavigationTemplate", "MediaTemplate", "ListTemplate", "GridTemplate",
            "MessageTemplate", "SignInTemplate", "LongMessageTemplate", "PaneTemplate", "SearchTemplate"
        };

        middleware_->config_manager()->add_profile("BMW", profile);
        middleware_->config_manager()->set_active_profile("BMW");
    }

    VehicleProfile get_active_profile() {
        auto result = middleware_->config_manager()->get_active_profile();
        if (result.is_ok()) {
            return result.value();
        }
        VehicleProfile profile;
        profile.vehicle_id = "fallback";
        return profile;
    }

    std::string get_target_name() const {
        return target_name_;
    }

    void setup_event_handlers() {
        auto& router = *middleware_->event_router();

        // Session connected
        router.subscribe(EventType::SessionConnected, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                session_connected_ = true;
                connection_completed_ = true;
                connection_failed_ = false;
                conn_cv_.notify_one();
                output_.print("[event] Session connected");
            }
        });

        // Session disconnected
        router.subscribe(EventType::SessionDisconnected, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                session_connected_ = false;
                audio_held_ = false;
                video_held_ = false;
                audio_token_.reset();
                video_token_.reset();
                output_.print("[event] Session disconnected");
            }
        });

        // Session error
        router.subscribe(EventType::SessionError, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                session_connected_ = false;  // Gate all projection commands
                session_error_ = true;       // Track error state for specific messages
                connection_completed_ = true;
                connection_failed_ = true;
                conn_cv_.notify_one();
                output_.print("[event] Session error - projection disabled");
            }
        });

        // Session capability changed
        router.subscribe(EventType::SessionCapabilityChanged, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                PP_LOG_INFO("[{}][Session] Capability negotiation completed: video={}x{} audio={} nav={} codecs={} templates={}",
                            target_name_,
                            e.get_details(),  // This would need parsing - using details for now
                            "", "", "", "", "");
                PP_LOG_DEBUG("[{}][Session] Negotiated caps details: {}", target_name_, e.get_details());
            }
        });

        // Resource events
        router.subscribe(EventType::AudioFocusGained, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                output_.print("[event] Audio focus gained");
            }
        });

        router.subscribe(EventType::AudioFocusLost, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                output_.print("[event] Audio focus lost");
            }
        });

        router.subscribe(EventType::VideoFocusGained, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                output_.print("[event] Video focus gained");
            }
        });

        router.subscribe(EventType::VideoFocusLost, [this](const Event& e) {
            if (session_id_.has_value() && e.session_id == *session_id_) {
                output_.print("[event] Video focus lost");
            }
        });

        // Input events - using get_details() instead of dynamic_cast
        router.subscribe(EventType::TouchDown, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::TouchUp, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::TouchMove, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::RotaryClockwise, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::RotaryCounterClockwise, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::RotaryPress, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::VoiceCommand, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::KeyPress, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });

        router.subscribe(EventType::KeyRelease, [this](const Event& e) {
            output_.print("[event] " + e.get_details());
        });
    }

    void wait_for_connection() {
        std::unique_lock<std::mutex> lock(conn_mutex_);
        connection_completed_ = false;
        connection_failed_ = false;

        // Wait up to 10 seconds for connection
        auto result = conn_cv_.wait_for(lock, std::chrono::seconds(10), [this] {
            return connection_completed_;
        });

        if (!result || connection_failed_) {
            session_connected_ = false;
        }
    }

    void wait_for_authentication() {
        if (!session_id_.has_value()) return;

        // Poll session state for up to 10 seconds waiting for Ready or Projecting
        for (int i = 0; i < 100; ++i) {
            auto state_result = middleware_->session_manager()->get_session_state(*session_id_);
            if (state_result.is_ok()) {
                SessionState state = state_result.value();
                if (state == SessionState::Ready || state == SessionState::Projecting) {
                    PP_LOG_INFO("[{}][Session] Authentication completed, state={}", target_name_,
                                state == SessionState::Ready ? "Ready" : "Projecting");
                    return;
                }
                if (state == SessionState::Error) {
                    PP_LOG_ERROR("[{}][Session] Authentication failed, state=Error", target_name_);
                    return;
                }
            }
            std::this_thread::sleep_for(std::chrono::milliseconds(100));
        }
        PP_LOG_WARN("[{}][Session] Authentication timed out", target_name_);
    }

    ParsedCommand disconnect_session_internal(bool is_shutdown) {
        if (!session_id_.has_value()) {
            return make_error(ParsedCommand{}, "No active session");
        }

        std::string sid = *session_id_;
        PP_LOG_INFO("[{}][Session] State: Projecting -> Disconnecting (releasing resources, closing transport)", target_name_);

        // Release resources first if held
        if (audio_held_ && audio_token_.has_value()) {
            PP_LOG_DEBUG("[{}][Session] Releasing audio token: {}", target_name_, audio_token_.value());
            middleware_->release_resource(audio_token_.value());
            audio_held_ = false;
            audio_token_.reset();
            if (!is_shutdown) output_.print("[event] Audio focus released (auto)");
        }
        if (video_held_ && video_token_.has_value()) {
            PP_LOG_DEBUG("[{}][Session] Releasing video token: {}", target_name_, video_token_.value());
            middleware_->release_resource(video_token_.value());
            video_held_ = false;
            video_token_.reset();
            if (!is_shutdown) output_.print("[event] Video surface released (auto)");
        }

        PP_LOG_DEBUG("[{}][Session] Calling session_manager disconnect for session: {}", target_name_, sid);
        auto result = middleware_->session_manager()->disconnect(sid);
        if (result.is_error()) {
            PP_LOG_WARN("[{}][Session] Disconnect returned error: {}", target_name_, result.error().message());
            if (!is_shutdown) output_.print("[warn] Disconnect returned error: " + result.error().message());
        }

        // Wait for disconnect event
        std::this_thread::sleep_for(std::chrono::milliseconds(500));

        session_id_.reset();
        session_connected_ = false;
        session_error_ = false;  // Reset error state on disconnect

        if (!is_shutdown) {
            PP_LOG_INFO("[{}][Session] State: Disconnecting -> Idle (transport closed, threads stopped)", target_name_);
            output_.print("[info] State: Stopping -> Disconnected");
            output_.print("[info] Session ended");
        }

        return make_success(ParsedCommand{});
    }

    ParsedCommand make_success(const ParsedCommand& cmd) {
        ParsedCommand result = cmd;
        result.error_message.clear();
        return result;
    }

    ParsedCommand make_error(const ParsedCommand& cmd, const std::string& msg) {
        ParsedCommand result = cmd;
        result.error_message = msg;
        return result;
    }
};

// ============================================================================
// Command line argument parsing
// ============================================================================

struct CliOptions {
    common::LogLevel log_level = common::LogLevel::Info;
    bool quiet = false;
    std::string target = "default";
    std::string transport = "usb";  // usb or bluetooth
    bool help = false;
};

CliOptions parse_args(int argc, char* argv[]) {
    CliOptions opts;
    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        if (arg == "--help" || arg == "-h") {
            opts.help = true;
        } else if (arg == "--quiet" || arg == "-q") {
            opts.quiet = true;
        } else if (arg == "--log-level" && i + 1 < argc) {
            std::string level = argv[++i];
            if (level == "debug") opts.log_level = common::LogLevel::Debug;
            else if (level == "info") opts.log_level = common::LogLevel::Info;
            else if (level == "warn") opts.log_level = common::LogLevel::Warn;
            else if (level == "error") opts.log_level = common::LogLevel::Error;
            else if (level == "trace") opts.log_level = common::LogLevel::Trace;
            else if (level == "critical") opts.log_level = common::LogLevel::Critical;
            else if (level == "off") opts.log_level = common::LogLevel::Off;
        } else if (arg == "--target" && i + 1 < argc) {
            opts.target = argv[++i];
        } else if (arg == "--transport" && i + 1 < argc) {
            std::string t = argv[++i];
            if (t == "usb" || t == "bluetooth") {
                opts.transport = t;
            }
        }
    }
    return opts;
}

void print_usage(const char* prog) {
    std::cout << "Usage: " << prog << " [options]\n"
              << "Options:\n"
              << "  --log-level <level>   Set log level (trace|debug|info|warn|error|critical|off)\n"
              << "  --quiet, -q           Suppress all log output (sets log level to off)\n"
              << "  --target <name>       Select target configuration (android_auto, ivi, smart_cluster, carplay)\n"
              << "  --transport <type>    Select transport type (usb|bluetooth) - default: usb\n"
              << "  --help, -h            Show this help\n";
}

// ============================================================================
// Main
// ============================================================================

int main(int argc, char* argv[]) {
    auto opts = parse_args(argc, argv);

    if (opts.help) {
        print_usage(argv[0]);
        return 0;
    }

    if (opts.quiet) {
        opts.log_level = common::LogLevel::Off;
    }

    common::Logger::instance().set_level(opts.log_level);

    // Create middleware and controller
    auto middleware = create_projection_middleware();
    AsyncOutput async_output;
    DemoController controller(std::move(middleware), async_output);
    controller.set_log_level(opts.log_level);
    controller.set_target(opts.target);
    controller.set_transport(opts.transport);

    // Start output thread
    std::thread output_thread([&async_output]() { async_output.run(); });

    // Initialize
    if (!controller.initialize()) {
        async_output.stop();
        output_thread.join();
        return 1;
    }

    // Print initial prompt
    async_output.print_prompt();

    // Main input loop
    std::string line;
    while (std::getline(std::cin, line)) {
        // Handle EOF
        if (std::cin.eof()) {
            break;
        }

        // Parse and execute command
        auto parsed = controller.parse_command(line);

        if (parsed.type == CommandType::Unknown) {
            if (!parsed.error_message.empty()) {
                async_output.print(parsed.error_message);
            }
        } else if (!parsed.is_valid()) {
            async_output.print(parsed.error_message);
        } else {
            ParsedCommand result;
            switch (parsed.type) {
                case CommandType::Help:
                    result = controller.handle_help(parsed);
                    break;
                case CommandType::Quit:
                    result = controller.handle_quit(parsed);
                    break;
                case CommandType::StartSession:
                    result = controller.handle_start_session(parsed);
                    break;
                case CommandType::DisconnectSession:
                    result = controller.handle_disconnect_session(parsed);
                    break;
                case CommandType::RenderVideo:
                    result = controller.handle_render_video(parsed);
                    break;
                case CommandType::RenderAudio:
                    result = controller.handle_render_audio(parsed);
                    break;
                case CommandType::DisconnectVideo:
                    result = controller.handle_disconnect_video(parsed);
                    break;
                case CommandType::DisconnectAudio:
                    result = controller.handle_disconnect_audio(parsed);
                    break;
                case CommandType::SendNavigation:
                    result = controller.handle_send_nav(parsed);
                    break;
                case CommandType::SendMedia:
                    result = controller.handle_send_media(parsed);
                    break;
                case CommandType::SendInput:
                    result = controller.handle_send_input(parsed);
                    break;
                case CommandType::Status:
                    result = controller.handle_status(parsed);
                    break;
                case CommandType::SetLogLevel:
                    result = controller.handle_set_log_level(parsed);
                    break;
                case CommandType::SimulateConnectionFailure:
                    result = controller.handle_simulate_connection_failure(parsed);
                    break;
                case CommandType::SimulateLinkLoss:
                    result = controller.handle_simulate_link_loss(parsed);
                    break;
                case CommandType::SimulateAuthFailure:
                    result = controller.handle_simulate_auth_failure(parsed);
                    break;
                case CommandType::SimulateReconnection:
                    result = controller.handle_simulate_reconnection(parsed);
                    break;
                default:
                    result = parsed;
                    result.error_message = "Unhandled command";
                    break;
            }

            if (!result.error_message.empty()) {
                async_output.print(result.error_message);
            }
        }

        if (controller.should_quit()) {
            break;
        }

        // Prompt is printed by async_output after each command output
    }

    // Handle EOF (Ctrl+D/Ctrl+Z) - same as quit
    if (std::cin.eof() && !controller.should_quit()) {
        controller.handle_quit(ParsedCommand{});
    }

    // Shutdown
    controller.shutdown();
    async_output.stop();
    output_thread.join();

    return 0;
}