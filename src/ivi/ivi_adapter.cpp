/**
 * @file ivi_adapter.cpp
 * @brief IVI Adapter implementation
 */

#include "ivi/ivi_adapter.hpp"
#include "common/common.hpp"
#include <thread>
#include <chrono>
#include <random>
#include <fmt/ranges.h>

namespace phone_projection {
namespace ivi {

// ============================================================================
// IVIAdapter Implementation
// ============================================================================

IVIConnectionManager* IVIAdapter::get_ivi_connection_manager() {
    return dynamic_cast<IVIConnectionManager*>(connection_manager_.get());
}

IVIResourceManager* IVIAdapter::get_ivi_resource_manager() {
    return dynamic_cast<IVIResourceManager*>(resource_manager_.get());
}

IVIInputHandler* IVIAdapter::get_ivi_input_handler() {
    return dynamic_cast<IVIInputHandler*>(input_handler_.get());
}

IVIUiRenderer* IVIAdapter::get_ivi_ui_renderer() {
    return dynamic_cast<IVIUiRenderer*>(ui_renderer_.get());
}

IVICapabilityProvider* IVIAdapter::get_ivi_capability_provider() {
    return dynamic_cast<IVICapabilityProvider*>(capability_provider_.get());
}

IVIAdapter::IVIAdapter() {
    metadata_.name = "ivi";
    metadata_.version = "1.0.0";
    metadata_.description = "IVI (In-Vehicle Infotainment) Mock Adapter";
    metadata_.supported_transports = {"ethernet", "usb", "wifi"};

    // IVI max capabilities - full infotainment (will be set after base constructor)
    // Base constructor calls create_components() which sets capabilities_
    // Then we update metadata_.max_capabilities in init_capabilities()
}

void IVIAdapter::create_components() {
    // Call base to create default components first (sets capabilities_)
    AndroidAutoAdapter::create_components();

    // Now override with IVI-specific components
    connection_manager_ = std::make_unique<IVIConnectionManager>();
    resource_manager_ = std::make_unique<IVIResourceManager>();
    input_handler_ = std::make_unique<IVIInputHandler>();
    ui_renderer_ = std::make_unique<IVIUiRenderer>();
    capability_provider_ = std::make_unique<IVICapabilityProvider>();
}

void IVIAdapter::init_capabilities() {
    // Initialize IVI-specific capabilities
    capabilities_.supports_touch = true;
    capabilities_.supports_rotary = true;
    capabilities_.supports_keyboard = true;
    capabilities_.supports_voice = true;
    capabilities_.supports_video = true;
    capabilities_.supports_audio = true;
    capabilities_.supports_navigation = true;
    capabilities_.max_video_width = 1920;
    capabilities_.max_video_height = 1080;
    capabilities_.supported_codecs = {"H264", "HEVC", "VP9"};
    capabilities_.supported_templates = {
        "NavigationTemplate", "MediaTemplate", "PhoneTemplate",
        "ClimateTemplate", "SettingsTemplate", "HomeTemplate",
        "AppLauncherTemplate", "SplitScreenTemplate",
        "ListTemplate", "GridTemplate", "PaneTemplate", "SearchTemplate"
    };

    // Update capability provider with IVI-specific capabilities
    if (capability_provider_) {
        capability_provider_->set_capabilities(capabilities_);
    }

    // Update metadata with IVI-specific capabilities
    metadata_.max_capabilities = capabilities_;
}

core::Result<void> IVIAdapter::initialize(const std::string& config) {
    PP_LOG_INFO("Initializing IVI Adapter");
    // Initialize IVI-specific capabilities and push to capability provider
    init_capabilities();
    // Create IVI-specific components (overriding base Android Auto components)
    create_components();
    return AndroidAutoAdapter::initialize(config);
}

core::Result<void> IVIAdapter::shutdown() {
    PP_LOG_INFO("Shutting down IVI Adapter");
    return AndroidAutoAdapter::shutdown();
}

void IVIAdapter::simulate_device_discovered(const core::VehicleProfile& profile) {
    if (auto* ivi_conn = get_ivi_connection_manager()) {
        ivi_conn->simulate_device_discovered(profile);
    }
}

void IVIAdapter::simulate_connection_established(const core::Capabilities& caps) {
    if (auto* ivi_conn = get_ivi_connection_manager()) {
        ivi_conn->simulate_connection_success(caps);
    }
}

void IVIAdapter::simulate_authentication_result(bool success) {
    // Would integrate with auth manager in real implementation
    PP_LOG_INFO("IVI Adapter: Authentication {}", success ? "success" : "failed");
}

void IVIAdapter::simulate_projection_started() {
    PP_LOG_INFO("IVI Adapter: Projection started");
}

void IVIAdapter::simulate_projection_stopped() {
    PP_LOG_INFO("IVI Adapter: Projection stopped");
}

void IVIAdapter::simulate_disconnection() {
    if (auto* ivi_conn = get_ivi_connection_manager()) {
        ivi_conn->simulate_link_loss();
    }
}

// ============================================================================
// IVIConnectionManager Implementation
// ============================================================================

IVIConnectionManager::IVIConnectionManager() = default;

IVIConnectionManager::~IVIConnectionManager() {
    stop_simulation_ = true;
    simulation_cv_.notify_all();
    if (simulation_thread_.joinable()) {
        simulation_thread_.join();
    }
}

core::Result<void> IVIConnectionManager::connect(const core::VehicleProfile& profile) {
    // Allow reconnection from Error state (e.g., after link loss) as well as Disconnected
    if (state_.load() != State::Disconnected && state_.load() != State::Error) {
        return core::Result<void>(core::make_error_code(core::ErrorCode::ConnectionRejected));
    }

    // Join any existing simulation thread before starting a new one
    if (simulation_thread_.joinable()) {
        stop_simulation_ = true;
        simulation_cv_.notify_all();
        simulation_thread_.join();
    }

    current_profile_ = profile;
    set_state(State::Connecting);

    PP_LOG_INFO("[IVI][Connection] Connecting via USB/WiFi to vehicle {}", profile.vehicle_id);
    PP_LOG_DEBUG("[IVI][Connection] Session connecting: screen={}x{}, transport={}, preferred_transport={}",
                 profile.screen_width, profile.screen_height, "USB", profile.preferred_transport);

    // Start simulation thread
    stop_simulation_ = false;
    simulation_thread_ = std::thread([this]() {
        // Simulate device discovery phase
        std::this_thread::sleep_for(std::chrono::milliseconds(500));

        if (stop_simulation_) return;

        // Simulate connection establishment
        std::this_thread::sleep_for(std::chrono::milliseconds(1000));

        if (stop_simulation_) return;

        // Simulate successful connection with negotiated capabilities
        core::Capabilities caps;
        caps.supports_touch = true;
        caps.supports_rotary = true;
        caps.supports_keyboard = true;
        caps.supports_voice = true;
        caps.supports_video = true;
        caps.supports_audio = true;
        caps.supports_navigation = true;
        caps.max_video_width = 1280;
        caps.max_video_height = 720;
        caps.supported_codecs = {"H264", "HEVC"};
        caps.supported_templates = {"NavigationTemplate", "MediaTemplate", "PhoneTemplate", "ListTemplate", "GridTemplate"};

        simulate_connection_success(caps);
    });

    return core::Result<void>();
}

core::Result<void> IVIConnectionManager::disconnect() {
    if (state_.load() == State::Disconnected) {
        return core::Result<void>();
    }

    set_state(State::Disconnecting);
    stop_simulation_ = true;
    simulation_cv_.notify_all();

    if (simulation_thread_.joinable()) {
        simulation_thread_.join();
    }

    set_state(State::Disconnected);
    return core::Result<void>();
}

core::Result<void> IVIConnectionManager::send_data(const std::vector<uint8_t>& data) {
    // Check connection state
    if (state_.load() != State::Connected) {
        return core::Result<void>(core::make_error_code(core::ErrorCode::ConnectionLost));
    }

    // Simulate sending data to phone
    PP_LOG_DEBUG("IVI Connection: Sending {} bytes", data.size());

    // Echo back for simulation (synchronously for safety)
    if (data_callback_) {
        std::vector<uint8_t> response = data;  // Echo
        notify_data_received(response);
    }

    return core::Result<void>();
}

void IVIConnectionManager::simulate_device_discovered(const core::VehicleProfile& profile) {
    // Called externally to simulate device discovery
    PP_LOG_INFO("IVI Connection: Device discovered - {}", profile.vehicle_id);
}

void IVIConnectionManager::simulate_connection_success(const core::Capabilities& caps) {
    if (stop_simulation_) return;

    set_state(State::Connected);
    notify_connection_complete(caps);

    PP_LOG_INFO("[IVI][Connection] Connected successfully (transport=USB, caps: video={}x{} audio=3 zones nav=on)",
                caps.max_video_width, caps.max_video_height);
    PP_LOG_DEBUG("[IVI][Connection] Negotiated caps: touch={} rotary={} keyboard={} voice={} video={}x{} audio={} nav={} codecs={} templates={}",
                 caps.supports_touch, caps.supports_rotary, caps.supports_keyboard, caps.supports_voice,
                 caps.max_video_width, caps.max_video_height,
                 caps.supports_audio ? "on" : "off",
                 caps.supports_navigation ? "on" : "off",
                 fmt::format("{}", fmt::join(caps.supported_codecs.begin(), caps.supported_codecs.end(), ",")),
                 fmt::format("{}", fmt::join(caps.supported_templates.begin(), caps.supported_templates.end(), ",")));
}

// ============================================================================
// IVIResourceManager Implementation
// ============================================================================

IVIResourceManager::IVIResourceManager() {
    // IVI has multiple instances of some resources (e.g., multiple audio zones)
    resource_counts_[ResourceType::AudioFocus] = 3;  // Main, passenger, rear
    resource_counts_[ResourceType::VideoSurface] = 2;  // Main, passenger
    resource_counts_[ResourceType::NavigationFocus] = 1;
    resource_counts_[ResourceType::InputFocus] = 3;  // Touch, rotary, voice per zone
    resource_counts_[ResourceType::SensorAccess] = 5;  // Various sensors
}

IVIResourceManager::ZoneResources IVIResourceManager::get_zone_resources(const std::string& zone_id) const {
    std::lock_guard<std::mutex> lock(mutex_);

    ZoneResources zone;
    for (const auto& [token, info] : granted_resources_) {
        if (info.zone_id == zone_id) {
            switch (info.type) {
                case ResourceType::AudioFocus: zone.audio_focus = true; break;
                case ResourceType::VideoSurface: zone.video_surface = true; break;
                case ResourceType::NavigationFocus: zone.navigation_focus = true; break;
                case ResourceType::InputFocus: zone.input_focus = true; break;
                default: break;
            }
        }
    }
    return zone;
}

// Override request_resource to handle multiple instances per type
core::Result<IVIResourceManager::ResourceGrant> IVIResourceManager::request_resource(ResourceType type, const std::string& session_id) {
    std::lock_guard<std::mutex> lock(mutex_);

    int available = resource_counts_[type];
    int used = 0;
    for (const auto& [token, info] : granted_resources_) {
        if (info.type == type) used++;
    }

    if (used >= available) {
        ResourceGrant grant;
        grant.type = type;
        grant.granted = false;
        grant.token = "";
        grant.timeout = std::chrono::milliseconds(0);
        return core::Result<ResourceGrant>(grant);
    }

    // Grant resource
    ResourceInfo info;
    info.type = type;
    info.token = common::generate_uuid();
    info.session_id = session_id;
    info.zone_id = "main";  // Default zone
    info.granted_time = std::chrono::steady_clock::now();

    granted_resources_[info.token] = info;

    ResourceGrant grant;
    grant.type = type;
    grant.granted = true;
    grant.token = info.token;
    grant.timeout = std::chrono::milliseconds(0);

    if (callback_) {
        callback_(type, true);
    }

    return core::Result<ResourceGrant>(std::move(grant));
}

// Override release_resource
core::Result<void> IVIResourceManager::release_resource(const std::string& token) {
    std::lock_guard<std::mutex> lock(mutex_);

    auto it = granted_resources_.find(token);
    if (it != granted_resources_.end()) {
        ResourceType type = it->second.type;
        granted_resources_.erase(it);

        if (callback_) {
            callback_(type, false);
        }
        return core::Result<void>();
    }

    return core::Result<void>(core::make_error_code(core::ErrorCode::InvalidArgument));
}

bool IVIResourceManager::is_resource_available(ResourceType type) const {
    std::lock_guard<std::mutex> lock(mutex_);

    int available = resource_counts_.at(type);
    int used = 0;
    for (const auto& [token, info] : granted_resources_) {
        if (info.type == type) used++;
    }

    return used < available;
}

// ============================================================================
// IVIInputHandler Implementation
// ============================================================================

IVIInputHandler::IVIInputHandler() {
    // IVI supports all input types
    add_supported_type(InputType::Touch);
    add_supported_type(InputType::Rotary);
    add_supported_type(InputType::Keyboard);
    add_supported_type(InputType::Voice);
    add_supported_type(InputType::HardwareKey);
}

core::Result<void> IVIInputHandler::send_input(const core::Event& event) {
    // Translate middleware event to IVI format
    PP_LOG_DEBUG("IVI Input: Sending event type {}", static_cast<int>(event.type));
    return core::Result<void>();
}

core::Result<void> IVIInputHandler::set_focus(bool focused) {
    focused_ = focused;
    PP_LOG_INFO("IVI Input: Focus {}", focused ? "gained" : "lost");
    return core::Result<void>();
}

void IVIInputHandler::simulate_hardware_key(uint32_t key_code, bool pressed, const std::string& session_id) {
    core::KeyEvent event(pressed ? core::KeyEvent::Action::Press : core::KeyEvent::Action::Release, key_code, session_id);
    notify_input_received(event);
}

void IVIInputHandler::simulate_touch(float x, float y, core::TouchEvent::Action action, const std::string& session_id) {
    core::TouchEvent event(action, x, y, session_id);
    notify_input_received(event);
}

void IVIInputHandler::simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id) {
    core::RotaryEvent event(action, steps, session_id);
    notify_input_received(event);
}

void IVIInputHandler::simulate_key(uint32_t key_code, core::KeyEvent::Action action, const std::string& session_id) {
    core::KeyEvent event(action, key_code, session_id);
    notify_input_received(event);
}

void IVIInputHandler::simulate_voice(const std::string& transcript, float confidence, bool is_final, const std::string& session_id) {
    core::VoiceEvent event(transcript, confidence, is_final, session_id);
    notify_input_received(event);
}

// ============================================================================
// IVIUiRenderer Implementation
// ============================================================================

IVIUiRenderer::IVIUiRenderer() {
    // Default IVI screen size
    surface_width_ = 1280;
    surface_height_ = 720;

    // Zone sizes
    zone_sizes_["main"] = {1280, 720};
    zone_sizes_["passenger"] = {800, 480};
    zone_sizes_["rear"] = {1024, 600};
}

core::Result<void> IVIUiRenderer::render_template(TemplateType type, const std::string& json_payload) {
    // Call base implementation
    auto result = UiRendererBase::render_template(type, json_payload);

    // Map to IVI-specific types
    if (type == TemplateType::NavigationTemplate) last_ivi_template_type_ = IVITemplateType::NavigationTemplate;
    else if (type == TemplateType::MediaTemplate) last_ivi_template_type_ = IVITemplateType::MediaTemplate;
    else if (type == TemplateType::MessageTemplate) last_ivi_template_type_ = IVITemplateType::PhoneTemplate;
    else if (type == TemplateType::SignInTemplate) last_ivi_template_type_ = IVITemplateType::ClimateTemplate;
    else if (type == TemplateType::LongMessageTemplate) last_ivi_template_type_ = IVITemplateType::SettingsTemplate;
    else if (type == TemplateType::ListTemplate) last_ivi_template_type_ = IVITemplateType::HomeTemplate;
    else if (type == TemplateType::GridTemplate) last_ivi_template_type_ = IVITemplateType::AppLauncherTemplate;
    else if (type == TemplateType::PaneTemplate) last_ivi_template_type_ = IVITemplateType::SplitScreenTemplate;
    else last_ivi_template_type_ = IVITemplateType::Custom;

    last_template_payload_ = json_payload;

    const char* type_str = "Unknown";
    switch (type) {
        case TemplateType::NavigationTemplate: type_str = "NavigationTemplate"; break;
        case TemplateType::MediaTemplate: type_str = "MediaTemplate"; break;
        case TemplateType::MessageTemplate: type_str = "MessageTemplate"; break;
        case TemplateType::SignInTemplate: type_str = "SignInTemplate"; break;
        case TemplateType::LongMessageTemplate: type_str = "LongMessageTemplate"; break;
        case TemplateType::ListTemplate: type_str = "ListTemplate"; break;
        case TemplateType::GridTemplate: type_str = "GridTemplate"; break;
        case TemplateType::PaneTemplate: type_str = "PaneTemplate"; break;
        case TemplateType::SearchTemplate: type_str = "SearchTemplate"; break;
        case TemplateType::Custom: type_str = "Custom"; break;
    }

    PP_LOG_INFO("[IVI][UI] Rendering {} to zone=main (1280x720), ivi_type={}", type_str, static_cast<int>(last_ivi_template_type_));
    PP_LOG_DEBUG("[IVI][UI] Payload: {}... (truncated), callback_fired=1, event_published=1", json_payload.substr(0, 80));
    return result;
}

core::Result<void> IVIUiRenderer::invalidate() {
    PP_LOG_DEBUG("IVI UI: Invalidating surface");
    return core::Result<void>();
}

core::Result<void> IVIUiRenderer::render_to_zone(const std::string& zone_id, TemplateType type, [[maybe_unused]] const std::string& json_payload) {
    // In real implementation, this would render to specific display zone
    PP_LOG_INFO("IVI UI: Rendered template {} to zone {}", static_cast<int>(type), zone_id);
    return core::Result<void>();
}

// ============================================================================
// IVICapabilityProvider Implementation
// ============================================================================

IVICapabilityProvider::IVICapabilityProvider() {
    // Initialize IVI-specific capabilities (overrides AndroidAutoCapabilityProvider defaults)
    capabilities_.supports_touch = true;
    capabilities_.supports_rotary = true;
    capabilities_.supports_keyboard = true;
    capabilities_.supports_voice = true;
    capabilities_.supports_video = true;
    capabilities_.supports_audio = true;
    capabilities_.supports_navigation = true;
    capabilities_.max_video_width = 1920;
    capabilities_.max_video_height = 1080;
    capabilities_.supported_codecs = {"H264", "HEVC", "VP9"};
    capabilities_.supported_templates = {
        "NavigationTemplate", "MediaTemplate", "PhoneTemplate",
        "ClimateTemplate", "SettingsTemplate", "HomeTemplate",
        "AppLauncherTemplate", "SplitScreenTemplate",
        "ListTemplate", "GridTemplate", "PaneTemplate", "SearchTemplate"
    };
}

// ============================================================================
// Factory Registration
// ============================================================================
// Registration is handled by REGISTER_ADAPTER macro in the header
// The inline function in the header ensures the translation unit is linked

} // namespace ivi
} // namespace phone_projection