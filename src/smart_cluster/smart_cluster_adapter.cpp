/**
 * @file smart_cluster_adapter.cpp
 * @brief Smart Cluster Adapter implementation
 */

#include "smart_cluster/smart_cluster_adapter.hpp"
#include "common/common.hpp"
#include <thread>
#include <chrono>
#include <random>
#include <fmt/ranges.h>

namespace phone_projection {
namespace smart_cluster {

// ============================================================================
// SmartClusterAdapter Implementation
// ============================================================================

SmartClusterConnectionManager* SmartClusterAdapter::get_sc_connection_manager() {
    return dynamic_cast<SmartClusterConnectionManager*>(connection_manager_.get());
}

SmartClusterResourceManager* SmartClusterAdapter::get_sc_resource_manager() {
    return dynamic_cast<SmartClusterResourceManager*>(resource_manager_.get());
}

SmartClusterInputHandler* SmartClusterAdapter::get_sc_input_handler() {
    return dynamic_cast<SmartClusterInputHandler*>(input_handler_.get());
}

SmartClusterUiRenderer* SmartClusterAdapter::get_sc_ui_renderer() {
    return dynamic_cast<SmartClusterUiRenderer*>(ui_renderer_.get());
}

SmartClusterCapabilityProvider* SmartClusterAdapter::get_sc_capability_provider() {
    return dynamic_cast<SmartClusterCapabilityProvider*>(capability_provider_.get());
}

SmartClusterAdapter::SmartClusterAdapter() {
    metadata_.name = "smart_cluster";
    metadata_.version = "1.0.0";
    metadata_.description = "Smart Cluster (Instrument Cluster) Mock Adapter";
    metadata_.supported_transports = {"can", "ethernet"};

    // Smart Cluster max capabilities - limited to cluster functions (will be set after base constructor)
}

void SmartClusterAdapter::create_components() {
    // Call base to create default components first (sets capabilities_)
    AndroidAutoAdapter::create_components();

    // Now override with Smart Cluster-specific components
    connection_manager_ = std::make_unique<SmartClusterConnectionManager>();
    resource_manager_ = std::make_unique<SmartClusterResourceManager>();
    input_handler_ = std::make_unique<SmartClusterInputHandler>();
    ui_renderer_ = std::make_unique<SmartClusterUiRenderer>();
    capability_provider_ = std::make_unique<SmartClusterCapabilityProvider>();
}

void SmartClusterAdapter::init_capabilities() {
    // Initialize Smart Cluster-specific capabilities
    capabilities_.supports_touch = false;
    capabilities_.supports_rotary = true;
    capabilities_.supports_keyboard = false;
    capabilities_.supports_voice = false;
    capabilities_.supports_video = true;  // Limited video for nav arrows
    capabilities_.supports_audio = false;  // Audio via separate bus
    capabilities_.supports_navigation = true;  // Turn-by-turn arrows
    capabilities_.max_video_width = 480;
    capabilities_.max_video_height = 320;
    capabilities_.supported_codecs = {"H264"};  // Minimal codec
    capabilities_.supported_templates = {
        "SpeedometerTemplate", "TachometerTemplate", "FuelGaugeTemplate",
        "TemperatureGaugeTemplate", "WarningLightsTemplate", "IndicatorLightsTemplate",
        "NavigationArrowTemplate", "TurnByTurnTemplate",
        "TripComputerTemplate", "DriverAssistTemplate"
    };

    // Update capability provider with Smart Cluster-specific capabilities
    if (capability_provider_) {
        capability_provider_->set_capabilities(capabilities_);
    }

    // Update metadata with Smart Cluster-specific capabilities
    metadata_.max_capabilities = capabilities_;
}

core::Result<void> SmartClusterAdapter::initialize(const std::string& config) {
    PP_LOG_INFO("Initializing Smart Cluster Adapter");
    // Initialize Smart Cluster-specific capabilities and push to capability provider
    init_capabilities();
    // Create Smart Cluster-specific components (overriding base Android Auto components)
    create_components();
    return AndroidAutoAdapter::initialize(config);
}

core::Result<void> SmartClusterAdapter::shutdown() {
    PP_LOG_INFO("Shutting down Smart Cluster Adapter");
    return AndroidAutoAdapter::shutdown();
}

void SmartClusterAdapter::simulate_device_discovered(const core::VehicleProfile& profile) {
    if (auto* sc_conn = get_sc_connection_manager()) {
        sc_conn->simulate_device_discovered(profile);
    }
}

void SmartClusterAdapter::simulate_connection_established(const core::Capabilities& caps) {
    if (auto* sc_conn = get_sc_connection_manager()) {
        sc_conn->simulate_connection_success(caps);
    }
}

void SmartClusterAdapter::simulate_authentication_result(bool success) {
    PP_LOG_INFO("Smart Cluster Adapter: Authentication {}", success ? "success" : "failed");
}

void SmartClusterAdapter::simulate_projection_started() {
    PP_LOG_INFO("Smart Cluster Adapter: Projection started (navigation arrows active)");
}

void SmartClusterAdapter::simulate_projection_stopped() {
    PP_LOG_INFO("Smart Cluster Adapter: Projection stopped");
}

void SmartClusterAdapter::simulate_disconnection() {
    if (auto* sc_conn = get_sc_connection_manager()) {
        sc_conn->simulate_link_loss();
    }
}

void SmartClusterAdapter::update_vehicle_speed(float speed_kmh) {
    if (auto* renderer = get_sc_ui_renderer()) {
        renderer->update_gauge_value("speed", speed_kmh, "km/h");
    }
}

void SmartClusterAdapter::update_engine_rpm(uint32_t rpm) {
    if (auto* renderer = get_sc_ui_renderer()) {
        renderer->update_gauge_value("rpm", static_cast<float>(rpm), "rpm");
    }
}

void SmartClusterAdapter::update_fuel_level(float level_percent) {
    if (auto* renderer = get_sc_ui_renderer()) {
        renderer->update_gauge_value("fuel", level_percent, "%");
    }
}

void SmartClusterAdapter::update_warning_lights(uint32_t warning_mask) {
    if (auto* renderer = get_sc_ui_renderer()) {
        // Bit 0: Check Engine, Bit 1: Oil Pressure, Bit 2: Battery, Bit 3: Brake, etc.
        if (warning_mask & 0x1) renderer->set_warning_light("check_engine", true, "red");
        if (warning_mask & 0x2) renderer->set_warning_light("oil_pressure", true, "red");
        if (warning_mask & 0x4) renderer->set_warning_light("battery", true, "red");
        if (warning_mask & 0x8) renderer->set_warning_light("brake", true, "red");
        if (warning_mask & 0x10) renderer->set_warning_light("abs", true, "amber");
        if (warning_mask & 0x20) renderer->set_warning_light("airbag", true, "red");
    }
}

void SmartClusterAdapter::update_navigation_arrow(const std::string& direction, float distance_m) {
    if (auto* renderer = get_sc_ui_renderer()) {
        renderer->set_navigation_arrow(direction, distance_m);
    }
}

// ============================================================================
// SmartClusterConnectionManager Implementation
// ============================================================================

SmartClusterConnectionManager::SmartClusterConnectionManager() = default;

SmartClusterConnectionManager::~SmartClusterConnectionManager() {
    stop_simulation_ = true;
    simulation_cv_.notify_all();
    if (simulation_thread_.joinable()) {
        simulation_thread_.join();
    }
}

core::Result<void> SmartClusterConnectionManager::connect(const core::VehicleProfile& profile) {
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

    PP_LOG_INFO("[SmartCluster][Connection] Connecting via CAN/Ethernet to vehicle {}", profile.vehicle_id);
    PP_LOG_DEBUG("[SmartCluster][Connection] Session connecting: screen={}x{}, transport=CAN+Ethernet, preferred_transport={}",
                 profile.screen_width, profile.screen_height, profile.preferred_transport);

    // Start simulation thread
    stop_simulation_ = false;
    simulation_thread_ = std::thread([this]() {
        // Simulate CAN bus initialization
        std::this_thread::sleep_for(std::chrono::milliseconds(200));

        if (stop_simulation_) return;

        // Simulate Ethernet link establishment
        std::this_thread::sleep_for(std::chrono::milliseconds(500));

        if (stop_simulation_) return;

        // Simulate successful connection with negotiated capabilities
        core::Capabilities caps;
        caps.supports_touch = false;
        caps.supports_rotary = true;
        caps.supports_keyboard = false;
        caps.supports_voice = false;
        caps.supports_video = true;
        caps.supports_audio = false;
        caps.supports_navigation = true;
        caps.max_video_width = 480;
        caps.max_video_height = 320;
        caps.supported_codecs = {"H264"};
        caps.supported_templates = {"SpeedometerTemplate", "TachometerTemplate", "FuelGaugeTemplate",
                                    "WarningLightsTemplate", "NavigationArrowTemplate", "TurnByTurnTemplate"};

        simulate_connection_success(caps);
    });

    return core::Result<void>();
}

core::Result<void> SmartClusterConnectionManager::disconnect() {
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

core::Result<void> SmartClusterConnectionManager::send_data(const std::vector<uint8_t>& data) {
    // Check connection state
    if (state_.load() != State::Connected) {
        return core::Result<void>(core::make_error_code(core::ErrorCode::ConnectionLost));
    }

    // Simulate sending data to phone
    PP_LOG_DEBUG("SC Connection: Sending {} bytes", data.size());

    // Echo back for simulation (synchronously for safety)
    if (data_callback_) {
        std::vector<uint8_t> response = data;  // Echo
        notify_data_received(response);
    }

    return core::Result<void>();
}

void SmartClusterConnectionManager::simulate_device_discovered(const core::VehicleProfile& profile) {
    PP_LOG_INFO("Smart Cluster Connection: Device discovered on CAN bus - {}", profile.vehicle_id);
}

void SmartClusterConnectionManager::simulate_connection_success(const core::Capabilities& caps) {
    if (stop_simulation_) return;

    set_state(State::Connected);
    notify_connection_complete(caps);

    PP_LOG_INFO("[SmartCluster][Connection] Connected successfully (transport=CAN+Ethernet, caps: video={}x{} audio=off nav=arrows)",
                caps.max_video_width, caps.max_video_height);
    PP_LOG_DEBUG("[SmartCluster][Connection] Negotiated caps: touch={} rotary={} keyboard={} voice={} video={}x{} audio={} nav={} codecs={} templates={}",
                 caps.supports_touch, caps.supports_rotary, caps.supports_keyboard, caps.supports_voice,
                 caps.max_video_width, caps.max_video_height,
                 caps.supports_audio ? "on" : "off",
                 caps.supports_navigation ? "on" : "off",
                 fmt::format("{}", fmt::join(caps.supported_codecs.begin(), caps.supported_codecs.end(), ",")),
                 fmt::format("{}", fmt::join(caps.supported_templates.begin(), caps.supported_templates.end(), ",")));
}

void SmartClusterConnectionManager::send_can_frame(uint32_t can_id, const std::vector<uint8_t>& data) {
    if (state_.load() != State::Connected) return;
    if (can_callback_) {
        can_callback_(can_id, data);
    }
}

void SmartClusterConnectionManager::register_can_callback(std::function<void(uint32_t, const std::vector<uint8_t>&)> callback) {
    can_callback_ = std::move(callback);
}

// ============================================================================
// SmartClusterResourceManager Implementation
// ============================================================================

SmartClusterResourceManager::SmartClusterResourceManager() {
    // Cluster has very limited resources (safety-critical)
    resource_counts_[ResourceType::AudioFocus] = 0;  // No audio on cluster
    resource_counts_[ResourceType::VideoSurface] = 1;  // Single display
    resource_counts_[ResourceType::NavigationFocus] = 1;  // Single nav context
    resource_counts_[ResourceType::InputFocus] = 1;  // Single input focus
    resource_counts_[ResourceType::SensorAccess] = 3;  // Vehicle sensors
}

core::Result<SmartClusterResourceManager::ResourceGrant> SmartClusterResourceManager::request_resource_with_priority(ResourceType type, const std::string& session_id, Priority priority) {
    std::lock_guard<std::mutex> lock(mutex_);

    int available = resource_counts_[type];
    int used = 0;
    for (const auto& [token, info] : granted_resources_) {
        if (info.type == type) used++;
    }

    // Check if we can preempt lower priority resources
    // SafetyCritical (0) is highest priority, Low (3) is lowest
    // We want to find a resource with LOWER priority (higher numeric value) than the request
    if (used >= available) {
        // Try to find a lower priority resource to preempt
        std::string preempt_token;
        int highest_preemptable_priority = -1;
        for (const auto& [token, info] : granted_resources_) {
            if (info.type == type && static_cast<int>(info.priority) > static_cast<int>(priority)) {
                // This resource has lower priority (higher numeric value) than requested
                if (static_cast<int>(info.priority) > highest_preemptable_priority) {
                    highest_preemptable_priority = static_cast<int>(info.priority);
                    preempt_token = token;
                }
            }
        }

        if (!preempt_token.empty()) {
            // Preempt the lower priority resource
            if (callback_) {
                callback_(type, false);  // Notify release
            }
            granted_resources_.erase(preempt_token);
            used--;
            PP_LOG_WARN("[SmartCluster][Resource] PREEMPTED: token={}, type={}, new_priority={}", preempt_token, static_cast<int>(type), static_cast<int>(priority));
        }
    }

    if (used >= available) {
        ResourceGrant grant;
        grant.type = type;
        grant.granted = false;
        grant.token = "";
        grant.timeout = std::chrono::milliseconds(0);
        PP_LOG_WARN("[SmartCluster][Resource] DENIED: type={}, available={}, used={}, session={} (priority={})",
                    static_cast<int>(type), available, used, session_id, static_cast<int>(priority));
        return core::Result<ResourceGrant>(grant);
    }

    // Grant resource
    ResourceInfo info;
    info.type = type;
    info.token = common::generate_uuid();
    info.session_id = session_id;
    info.priority = priority;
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

    PP_LOG_INFO("[SmartCluster][Resource] GRANTED: type={}, token={}, priority={}, available={}, used={}, session={}",
                static_cast<int>(type), info.token, static_cast<int>(priority), available, used + 1, session_id);
    PP_LOG_DEBUG("[SmartCluster][Resource] Grant details: token={}, type={}, priority={}, timeout=none", info.token, static_cast<int>(type), static_cast<int>(priority));
    return core::Result<ResourceGrant>(grant);
}

// Override base request_resource to use Normal priority
core::Result<SmartClusterResourceManager::ResourceGrant> SmartClusterResourceManager::request_resource(ResourceType type, const std::string& session_id) {
    return request_resource_with_priority(type, session_id, Priority::Normal);
}

// Override base release_resource
core::Result<void> SmartClusterResourceManager::release_resource(const std::string& token) {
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

// Override base is_resource_available
bool SmartClusterResourceManager::is_resource_available(ResourceType type) const {
    std::lock_guard<std::mutex> lock(mutex_);

    int available = resource_counts_.at(type);
    int used = 0;
    for (const auto& [token, info] : granted_resources_) {
        if (info.type == type) used++;
    }

    return used < available;
}

// ============================================================================
// SmartClusterInputHandler Implementation
// ============================================================================

SmartClusterInputHandler::SmartClusterInputHandler() {
    // Clear all supported types and add only what cluster supports
    supported_types_.clear();
    add_supported_type(InputType::Rotary);
    add_supported_type(InputType::HardwareKey);
}

core::Result<void> SmartClusterInputHandler::send_input(const core::Event& event) {
    // Translate middleware event to Smart Cluster format
    PP_LOG_DEBUG("SC Input: Sending event type {}", static_cast<int>(event.type));
    return core::Result<void>();
}

core::Result<void> SmartClusterInputHandler::set_focus(bool focused) {
    PP_LOG_INFO("SC Input: Focus {}", focused ? "gained" : "lost");
    return core::Result<void>();
}

void SmartClusterInputHandler::simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id) {
    core::RotaryEvent event(action, steps, session_id);
    notify_input_received(event);
}

void SmartClusterInputHandler::simulate_hardware_key(uint32_t key_code, bool pressed, const std::string& session_id) {
    core::KeyEvent event(pressed ? core::KeyEvent::Action::Press : core::KeyEvent::Action::Release, key_code, session_id);
    notify_input_received(event);
}

void SmartClusterInputHandler::simulate_stalk_control(uint32_t stalk_id, int32_t position, const std::string& session_id) {
    // Stalk control is modeled as a rotary event with special encoding
    // Encode stalk_id in steps for simulation (steps = position * 1000 + stalk_id)
    int32_t encoded_steps = position * 1000 + static_cast<int32_t>(stalk_id);
    core::RotaryEvent event(core::RotaryEvent::Action::Clockwise, encoded_steps, session_id);
    notify_input_received(event);
}

// ============================================================================
// SmartClusterUiRenderer Implementation
// ============================================================================

SmartClusterUiRenderer::SmartClusterUiRenderer() {
    // Default cluster screen size
    surface_width_ = 480;
    surface_height_ = 320;
}

core::Result<void> SmartClusterUiRenderer::render_template(TemplateType type, const std::string& json_payload) {
    // Call base implementation
    auto result = UiRendererBase::render_template(type, json_payload);

    // Map to cluster-specific types
    switch (type) {
        case TemplateType::NavigationTemplate:
            last_sc_template_type_ = SCTemplateType::NavigationArrowTemplate;
            break;
        case TemplateType::MediaTemplate:
            last_sc_template_type_ = SCTemplateType::MediaTemplate;
            break;
        case TemplateType::MessageTemplate:
            last_sc_template_type_ = SCTemplateType::WarningLightsTemplate;
            break;
        case TemplateType::ListTemplate:
            last_sc_template_type_ = SCTemplateType::TripComputerTemplate;
            break;
        default:
            last_sc_template_type_ = SCTemplateType::Custom;
            break;
    }

    last_template_payload_ = json_payload;

    const char* type_str = "Unknown";
    switch (type) {
        case TemplateType::NavigationTemplate: type_str = "NavigationTemplate"; break;
        case TemplateType::MediaTemplate: type_str = "MediaTemplate"; break;
        case TemplateType::MessageTemplate: type_str = "MessageTemplate"; break;
        case TemplateType::ListTemplate: type_str = "ListTemplate"; break;
        case TemplateType::Custom: type_str = "Custom"; break;
    }

    PP_LOG_INFO("[SmartCluster][UI] Rendering {} as {} to cluster screen (480x320)", type_str, static_cast<int>(last_sc_template_type_));
    PP_LOG_DEBUG("[SmartCluster][UI] Payload: {}... (truncated), callback_fired=1, event_published=1", json_payload.substr(0, 80));
    return result;
}

core::Result<void> SmartClusterUiRenderer::invalidate() {
    PP_LOG_DEBUG("SC UI: Invalidating surface");
    return core::Result<void>();
}

core::Result<void> SmartClusterUiRenderer::update_gauge_value(const std::string& gauge_name, float value, const std::string& unit) {
    // Direct gauge update for performance (bypasses template system)
    nlohmann::json payload;
    payload["gauge"] = gauge_name;
    payload["value"] = value;
    payload["unit"] = unit;
    payload["timestamp"] = std::chrono::system_clock::now().time_since_epoch().count();

    // In real implementation, this would directly update the gauge hardware
    PP_LOG_DEBUG("Smart Cluster UI: Gauge update - {} = {} {}", gauge_name, value, unit);
    return core::Result<void>();
}

core::Result<void> SmartClusterUiRenderer::set_warning_light(const std::string& light_name, bool active, const std::string& color) {
    nlohmann::json payload;
    payload["light"] = light_name;
    payload["active"] = active;
    payload["color"] = color;
    payload["timestamp"] = std::chrono::system_clock::now().time_since_epoch().count();

    PP_LOG_DEBUG("Smart Cluster UI: Warning light {} = {} ({})", light_name, active ? "ON" : "OFF", color);
    return core::Result<void>();
}

core::Result<void> SmartClusterUiRenderer::set_navigation_arrow(const std::string& arrow_type, float distance_m) {
    nlohmann::json payload;
    payload["arrow_type"] = arrow_type;  // "left", "right", "straight", "uturn", "roundabout"
    payload["distance_m"] = distance_m;
    payload["timestamp"] = std::chrono::system_clock::now().time_since_epoch().count();

    PP_LOG_DEBUG("Smart Cluster UI: Navigation arrow {} at {:.0f}m", arrow_type, distance_m);
    return core::Result<void>();
}

// ============================================================================
// SmartClusterCapabilityProvider Implementation
// ============================================================================

SmartClusterCapabilityProvider::SmartClusterCapabilityProvider() {
    // Initialize Smart Cluster-specific capabilities (overrides AndroidAutoCapabilityProvider defaults)
    capabilities_.supports_touch = false;
    capabilities_.supports_rotary = true;
    capabilities_.supports_keyboard = false;
    capabilities_.supports_voice = false;
    capabilities_.supports_video = true;  // Limited video for nav arrows
    capabilities_.supports_audio = false;  // Audio via separate bus
    capabilities_.supports_navigation = true;  // Turn-by-turn arrows
    capabilities_.max_video_width = 480;
    capabilities_.max_video_height = 320;
    capabilities_.supported_codecs = {"H264"};  // Minimal codec
    capabilities_.supported_templates = {
        "SpeedometerTemplate", "TachometerTemplate", "FuelGaugeTemplate",
        "TemperatureGaugeTemplate", "WarningLightsTemplate", "IndicatorLightsTemplate",
        "NavigationArrowTemplate", "TurnByTurnTemplate",
        "TripComputerTemplate", "DriverAssistTemplate"
    };
}

// ============================================================================
// Factory Registration
// ============================================================================
// Registration is handled by REGISTER_ADAPTER macro in the header
// The inline function in the header ensures the translation unit is linked

} // namespace smart_cluster
} // namespace phone_projection