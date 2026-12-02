/**
 * @file android_auto_adapter.hpp
 * @brief Android Auto platform adapter implementation
 */

#pragma once

#include "platform/platform_adapter.hpp"
#include "platform/connection_manager.hpp"
#include "platform/resource_manager.hpp"
#include "platform/input_handler.hpp"
#include "platform/ui_renderer.hpp"
#include "platform/capability_provider.hpp"
#include "common/common.hpp"
#include <memory>
#include <thread>
#include <atomic>
<<<<<<< HEAD
=======
#include <algorithm>
>>>>>>> main

namespace phone_projection {
namespace android_auto {

using core::Result;

/**
 * @brief Android Auto connection manager (simulated)
 *
 * Simulates USB/Bluetooth connection establishment and data transfer
 * for Android Auto projection sessions.
 */
class AndroidAutoConnectionManager : public platform::ConnectionManagerBase {
public:
<<<<<<< HEAD
    AndroidAutoConnectionManager() = default;
    ~AndroidAutoConnectionManager() override {
        if (simulation_thread_.joinable()) {
            stop_simulation_ = true;
            simulation_cv_.notify_all();
            simulation_thread_.join();
        }
    }

    Result<void> connect(const core::VehicleProfile& profile) override {
        // Allow reconnection from Error state (e.g., after link loss) as well as Disconnected
        if (state_.load() != State::Disconnected && state_.load() != State::Error) {
            return Result<void>(core::make_error_code(core::ErrorCode::ConnectionRejected));
        }

        // Join any existing simulation thread before starting a new one
        if (simulation_thread_.joinable()) {
            stop_simulation_ = true;
            simulation_cv_.notify_all();
            simulation_thread_.join();
        }

        set_state(State::Connecting);
        current_profile_ = profile;
        stop_simulation_ = false;

        // Start connection simulation in background
        simulation_thread_ = std::thread([this] { run_connection_simulation(); });

        return Result<void>();
    }

    Result<void> disconnect() override {
        if (state_.load() == State::Disconnected) {
            return Result<void>();
        }

        set_state(State::Disconnecting);
        stop_simulation_ = true;
        simulation_cv_.notify_all();

        if (simulation_thread_.joinable()) {
            simulation_thread_.join();
        }

        set_state(State::Disconnected);
        return Result<void>();
    }

    Result<void> send_data(const std::vector<uint8_t>& data) override {
        // Simulate sending data to phone
        PP_LOG_DEBUG("AA Connection: Sending {} bytes", data.size());

        // Echo back for simulation (in real implementation, this goes to transport)
        if (data_callback_) {
            // Simulate response synchronously for safety (no detached threads)
            std::vector<uint8_t> response = data;  // Echo
            notify_data_received(response);
        }

        return Result<void>();
    }

private:
    void run_connection_simulation() {
        std::unique_lock<std::mutex> lock(simulation_mutex_);

        // Simulate connection phases
        std::this_thread::sleep_for(std::chrono::milliseconds(500));
        if (stop_simulation_) return;

        // Simulate USB enumeration / BT pairing
        PP_LOG_INFO("AA Connection: Transport connected");

        std::this_thread::sleep_for(std::chrono::milliseconds(300));
        if (stop_simulation_) return;

        // Simulate protocol handshake
        PP_LOG_INFO("AA Connection: Protocol handshake complete");

        std::this_thread::sleep_for(std::chrono::milliseconds(200));
        if (stop_simulation_) return;

        // Connection established - negotiate capabilities based on vehicle profile
        core::Capabilities negotiated;
        negotiated.supports_touch = current_profile_.capabilities.supports_touch;
        negotiated.supports_rotary = current_profile_.capabilities.supports_rotary;
        negotiated.supports_keyboard = current_profile_.capabilities.supports_keyboard;
        negotiated.supports_voice = current_profile_.capabilities.supports_voice;
        negotiated.supports_video = current_profile_.capabilities.supports_video;
        negotiated.supports_audio = current_profile_.capabilities.supports_audio;
        negotiated.supports_navigation = current_profile_.capabilities.supports_navigation;
        negotiated.max_video_width = std::min(current_profile_.capabilities.max_video_width,
                                              static_cast<uint32_t>(1920));
        negotiated.max_video_height = std::min(current_profile_.capabilities.max_video_height,
                                               static_cast<uint32_t>(1080));
        negotiated.supported_codecs = {"H264", "VP8", "VP9"};
        negotiated.supported_templates = {
            "NavigationTemplate", "MediaTemplate", "MessageTemplate",
            "SignInTemplate", "LongMessageTemplate", "ListTemplate",
            "GridTemplate", "PaneTemplate", "SearchTemplate"
        };

        set_state(State::Connected);
        PP_LOG_INFO("AA Connection: Session established");

        // Notify connection complete with negotiated capabilities
        notify_connection_complete(negotiated);

        // Simulate ongoing connection (heartbeat, etc.)
        while (!stop_simulation_) {
            if (simulation_cv_.wait_for(lock, std::chrono::seconds(5)) == std::cv_status::timeout) {
                // Send simulated heartbeat/data
                if (data_callback_) {
                    std::vector<uint8_t> heartbeat = {0xAA, 0x55, 0x01, 0x00};  // Simulated heartbeat
                    notify_data_received(heartbeat);
                }
            }
        }

        PP_LOG_INFO("AA Connection: Simulation stopped");
    }
=======
    AndroidAutoConnectionManager();
    ~AndroidAutoConnectionManager() override;

    Result<void> connect(const core::VehicleProfile& profile) override;
    Result<void> disconnect() override;
    Result<void> send_data(const std::vector<uint8_t>& data) override;

    // Failure simulation methods
    Result<void> simulate_connection_failure(core::ErrorCode error) override;
    Result<void> simulate_link_loss() override;

protected:
    std::optional<core::Capabilities> on_connection_established() override;

private:
    void run_connection_simulation();
>>>>>>> main

    core::VehicleProfile current_profile_;
    std::thread simulation_thread_;
    std::mutex simulation_mutex_;
    std::condition_variable simulation_cv_;
    std::atomic<bool> stop_simulation_{true};
<<<<<<< HEAD

public:
    // Failure simulation methods
    core::Result<void> simulate_connection_failure(core::ErrorCode error) override {
        stop_simulation_ = true;
        if (simulation_thread_.joinable()) {
            simulation_thread_.join();
        }
        // Delegate to base class implementation for proper state transition
        return ConnectionManagerBase::simulate_connection_failure(error);
    }

    core::Result<void> simulate_link_loss() override {
        if (state_.load() != State::Connected) return core::Result<void>(core::make_error_code(core::ErrorCode::InternalError));
        stop_simulation_ = true;
        if (simulation_thread_.joinable()) {
            simulation_thread_.join();
        }
        State old_state = state_.load();
        set_state(State::Error, core::ErrorCode::ConnectionLost);
        if (callback_) {
            callback_(old_state, State::Error, core::ErrorCode::ConnectionLost);
        }
        PP_LOG_WARN("AA Connection: Link lost");
        return core::Result<void>();
    }
=======
    core::Capabilities negotiated_;
>>>>>>> main
};

/**
 * @brief Android Auto resource manager
 *
 * Manages Android Auto specific resources: audio focus, video surface, etc.
 */
class AndroidAutoResourceManager : public platform::ResourceManagerBase {
public:
<<<<<<< HEAD
    AndroidAutoResourceManager() {
        // Android Auto supports all standard resources
        resource_state_[ResourceType::AudioFocus] = {false, "", ""};
        resource_state_[ResourceType::VideoSurface] = {false, "", ""};
        resource_state_[ResourceType::NavigationFocus] = {false, "", ""};
        resource_state_[ResourceType::InputFocus] = {false, "", ""};
    }

    ~AndroidAutoResourceManager() override = default;

    Result<ResourceGrant> request_resource(ResourceType type, const std::string& session_id) override {
        // Android Auto specific resource handling
        switch (type) {
            case ResourceType::AudioFocus:
                PP_LOG_INFO("AA Resource: Requesting audio focus for session {}", session_id);
                break;
            case ResourceType::VideoSurface:
                PP_LOG_INFO("AA Resource: Requesting video surface for session {}", session_id);
                break;
            case ResourceType::NavigationFocus:
                PP_LOG_INFO("AA Resource: Requesting navigation focus for session {}", session_id);
                break;
            case ResourceType::InputFocus:
                PP_LOG_INFO("AA Resource: Requesting input focus for session {}", session_id);
                break;
            default:
                break;
        }
        return ResourceManagerBase::request_resource(type, session_id);
    }
=======
    AndroidAutoResourceManager();
    ~AndroidAutoResourceManager() override;

    Result<core::IResourceManager::ResourceGrant> request_resource(core::IResourceManager::ResourceType type, const std::string& session_id) override;
>>>>>>> main
};

/**
 * @brief Android Auto input handler
 *
 * Handles input event translation between middleware and Android Auto.
 * Simulates rotary, touch, keyboard, and voice input.
 */
class AndroidAutoInputHandler : public platform::InputHandlerBase {
public:
<<<<<<< HEAD
    AndroidAutoInputHandler() {
        // Android Auto supports all input types
        add_supported_type(InputType::Touch);
        add_supported_type(InputType::Rotary);
        add_supported_type(InputType::Keyboard);
        add_supported_type(InputType::Voice);
        add_supported_type(InputType::HardwareKey);
    }

    ~AndroidAutoInputHandler() override = default;

    Result<void> send_input(const core::Event& event) override {
        // Translate middleware event to Android Auto format
        PP_LOG_DEBUG("AA Input: Sending event type {}", static_cast<int>(event.type));

        // In real implementation, this would serialize to AA protocol
        // For simulation, we just log and potentially echo back

        return Result<void>();
    }

    Result<void> set_focus(bool focused) override {
        PP_LOG_INFO("AA Input: Focus {}", focused ? "gained" : "lost");
        return Result<void>();
    }

    // Simulate receiving input from Android Auto (for testing)
    void simulate_touch(float x, float y, core::TouchEvent::Action action, const std::string& session_id) {
        core::TouchEvent event(action, x, y, session_id);
        notify_input_received(event);
    }

    void simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id) {
        core::RotaryEvent event(action, steps, session_id);
        notify_input_received(event);
    }

    void simulate_key(uint32_t key_code, core::KeyEvent::Action action, const std::string& session_id) {
        core::KeyEvent event(action, key_code, session_id);
        notify_input_received(event);
    }

    void simulate_voice(const std::string& transcript, float confidence, bool is_final, const std::string& session_id) {
        core::VoiceEvent event(transcript, confidence, is_final, session_id);
        notify_input_received(event);
    }
=======
    AndroidAutoInputHandler();
    ~AndroidAutoInputHandler() override;

    Result<void> send_input(const core::Event& event) override;
    Result<void> set_focus(bool focused) override;

    // Simulate receiving input from Android Auto (for testing)
    void simulate_touch(float x, float y, core::TouchEvent::Action action, const std::string& session_id);
    void simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id);
    void simulate_key(uint32_t key_code, core::KeyEvent::Action action, const std::string& session_id);
    void simulate_voice(const std::string& transcript, float confidence, bool is_final, const std::string& session_id);
>>>>>>> main
};

/**
 * @brief Android Auto UI renderer
 *
 * Handles template rendering for Android Auto's Car App Library.
 * Simulates template rendering to a virtual surface.
 */
class AndroidAutoUiRenderer : public platform::UiRendererBase {
public:
<<<<<<< HEAD
    AndroidAutoUiRenderer() {
        surface_width_ = 800;
        surface_height_ = 480;
    }

    ~AndroidAutoUiRenderer() override = default;

    Result<void> render_template(TemplateType type, const std::string& json_payload) override {
        PP_LOG_INFO("AA UI: Rendering template {} with payload size {}",
                    static_cast<int>(type), json_payload.size());

        last_template_type_ = type;
        last_template_payload_ = json_payload;

        // In real implementation, this would send template to Car Service
        // For simulation, we just store and notify
        notify_template_change(type, json_payload);

        return Result<void>();
    }

    Result<void> invalidate() override {
        PP_LOG_DEBUG("AA UI: Invalidating surface");
        // Would trigger re-render in real implementation
        return Result<void>();
    }

    TemplateType get_last_template_type() const { return last_template_type_; }
    const std::string& get_last_template_payload() const { return last_template_payload_; }

private:
    TemplateType last_template_type_ = TemplateType::Custom;
=======
    AndroidAutoUiRenderer();
    ~AndroidAutoUiRenderer() override;

    Result<void> render_template(core::IUiRenderer::TemplateType type, const std::string& json_payload) override;
    Result<void> invalidate() override;

    core::IUiRenderer::TemplateType get_last_template_type() const;
    const std::string& get_last_template_payload() const;

private:
    core::IUiRenderer::TemplateType last_template_type_ = core::IUiRenderer::TemplateType::Custom;
>>>>>>> main
    std::string last_template_payload_;
};

/**
 * @brief Android Auto capability provider
 *
 * Defines Android Auto specific capabilities and handles negotiation.
 */
class AndroidAutoCapabilityProvider : public platform::CapabilityProviderBase {
public:
<<<<<<< HEAD
    AndroidAutoCapabilityProvider() {
        capabilities_.supports_touch = true;
        capabilities_.supports_rotary = true;
        capabilities_.supports_keyboard = true;
        capabilities_.supports_voice = true;
        capabilities_.supports_video = true;
        capabilities_.supports_audio = true;
        capabilities_.supports_navigation = true;
        capabilities_.max_video_width = 1920;
        capabilities_.max_video_height = 1080;
        capabilities_.supported_codecs = {"H264", "VP8", "VP9"};
        capabilities_.supported_templates = {
            "NavigationTemplate",
            "MediaTemplate",
            "MessageTemplate",
            "SignInTemplate",
            "LongMessageTemplate",
            "ListTemplate",
            "GridTemplate",
            "PaneTemplate",
            "SearchTemplate"
        };
    }

    ~AndroidAutoCapabilityProvider() override = default;

    const core::Capabilities& get_capabilities() const override {
        return capabilities_;
    }
=======
    AndroidAutoCapabilityProvider();
    ~AndroidAutoCapabilityProvider() override;

    const core::Capabilities& get_capabilities() const override;
>>>>>>> main
};

/**
 * @brief Android Auto platform adapter
 *
 * Main adapter class that composes all Android Auto components.
 * Designed as a base class for IVI and Smart Cluster variants.
 */
class AndroidAutoAdapter : public platform::PlatformAdapterBase {
public:
<<<<<<< HEAD
    AndroidAutoAdapter() {
        metadata_.name = "android_auto";
        metadata_.version = "1.0.0";
        metadata_.description = "Android Auto Projection Adapter (Simulated)";
        metadata_.supported_transports = {"usb", "bluetooth"};

        // Initialize base capabilities
        init_capabilities();

        // Set max capabilities to base capabilities initially
        metadata_.max_capabilities = capabilities_;

        // Create components (virtual, can be overridden by derived classes)
        create_components();
    }

    ~AndroidAutoAdapter() override = default;

    Result<void> initialize([[maybe_unused]] const std::string& config) override {
        if (initialized_) {
            return Result<void>(core::make_error_code(core::ErrorCode::InternalError));
        }
        PP_LOG_INFO("Initializing Android Auto Adapter");
        initialized_ = true;
        return Result<void>();
    }

    Result<void> shutdown() override {
        PP_LOG_INFO("Shutting down Android Auto Adapter");
        if (connection_manager_) {
            connection_manager_->disconnect();
        }
        initialized_ = false;
        return Result<void>();
    }

protected:
    // Virtual method for derived classes to create their specific components
    virtual void create_components() {
        connection_manager_ = std::make_unique<AndroidAutoConnectionManager>();
        resource_manager_ = std::make_unique<AndroidAutoResourceManager>();
        input_handler_ = std::make_unique<AndroidAutoInputHandler>();
        ui_renderer_ = std::make_unique<AndroidAutoUiRenderer>();
        capability_provider_ = std::make_unique<AndroidAutoCapabilityProvider>();
    }

    // Initialize base capabilities - can be overridden by derived classes
    virtual void init_capabilities() {
        capabilities_.supports_touch = true;
        capabilities_.supports_rotary = true;
        capabilities_.supports_keyboard = true;
        capabilities_.supports_voice = true;
        capabilities_.supports_video = true;
        capabilities_.supports_audio = true;
        capabilities_.supports_navigation = true;
        capabilities_.max_video_width = 1920;
        capabilities_.max_video_height = 1080;
        capabilities_.supported_codecs = {"H264", "VP8", "VP9"};
        capabilities_.supported_templates = {
            "NavigationTemplate", "MediaTemplate", "MessageTemplate",
            "SignInTemplate", "LongMessageTemplate", "ListTemplate",
            "GridTemplate", "PaneTemplate", "SearchTemplate"
        };
    }
=======
    AndroidAutoAdapter();
    ~AndroidAutoAdapter() override;

    Result<void> initialize([[maybe_unused]] const std::string& config) override;
    Result<void> shutdown() override;

protected:
    // Virtual method for derived classes to create their specific components
    virtual void create_components();

    // Initialize base capabilities - can be overridden by derived classes
    virtual void init_capabilities();
>>>>>>> main

    core::Capabilities capabilities_;
    bool initialized_ = false;
};

} // namespace android_auto
} // namespace phone_projection

// Register the adapter
REGISTER_ADAPTER(phone_projection::android_auto::AndroidAutoAdapter, android_auto);

namespace phone_projection {
namespace android_auto {

// Explicit registration function for static library linkage
inline void register_android_auto_adapter() {
    // This function ensures the adapter is registered even if the header
    // is not included in a translation unit. The REGISTER_ADAPTER macro
    // above handles registration when the header is included.
    (void)sizeof(AndroidAutoAdapter);  // Force instantiation
}

} // namespace android_auto
} // namespace phone_projection