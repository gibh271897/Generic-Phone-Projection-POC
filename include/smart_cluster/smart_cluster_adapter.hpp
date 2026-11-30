/**
 * @file smart_cluster_adapter.hpp
 * @brief Smart Cluster Mock Adapter
 *
 * Simulates an instrument cluster display with:
 * - Speed, RPM, fuel, warnings, navigation arrows
 * - Small screen (480x320), rotary + hardware keys
 * - Safety-critical (ASIL-B considerations)
 * - CAN, Ethernet transports
 */

#pragma once

#include "android_auto/android_auto_adapter.hpp"
#include "platform/platform_adapter.hpp"
#include <memory>
#include <thread>
#include <atomic>
#include <chrono>
#include <functional>
#include <mutex>
#include <map>
#include <string>
#include <vector>

namespace phone_projection {
namespace smart_cluster {

// Forward declarations
class SmartClusterConnectionManager;
class SmartClusterResourceManager;
class SmartClusterInputHandler;
class SmartClusterUiRenderer;
class SmartClusterCapabilityProvider;

/**
 * Smart Cluster Adapter - Mock implementation for Instrument Clusters
 * Inherits from AndroidAutoAdapter as Smart Cluster is a variant of Android Auto with different limits
 */
class SmartClusterAdapter : public android_auto::AndroidAutoAdapter {
public:
    SmartClusterAdapter();
    ~SmartClusterAdapter() override = default;

    // IPlatformAdapter interface
    core::Result<void> initialize(const std::string& config) override;
    core::Result<void> shutdown() override;

    // Smart Cluster-specific simulation methods
    void simulate_device_discovered(const core::VehicleProfile& profile);
    void simulate_connection_established(const core::Capabilities& caps);
    void simulate_authentication_result(bool success);
    void simulate_projection_started();
    void simulate_projection_stopped();
    void simulate_disconnection();

    // Cluster-specific data updates
    void update_vehicle_speed(float speed_kmh);
    void update_engine_rpm(uint32_t rpm);
    void update_fuel_level(float level_percent);
    void update_warning_lights(uint32_t warning_mask);
    void update_navigation_arrow(const std::string& direction, float distance_m);

    // Getters for test access (implemented in .cpp)
    SmartClusterConnectionManager* get_sc_connection_manager();
    SmartClusterResourceManager* get_sc_resource_manager();
    SmartClusterInputHandler* get_sc_input_handler();
    SmartClusterUiRenderer* get_sc_ui_renderer();
    SmartClusterCapabilityProvider* get_sc_capability_provider();

protected:
    // Override to create Smart Cluster-specific components
    void create_components() override;
    void init_capabilities() override;
};

/**
 * Smart Cluster Connection Manager - CAN/Ethernet connection
 * Inherits from AndroidAutoConnectionManager for shared Android Auto connection logic
 */
class SmartClusterConnectionManager : public android_auto::AndroidAutoConnectionManager {
public:
    SmartClusterConnectionManager();
    ~SmartClusterConnectionManager() override;

    core::Result<void> connect(const core::VehicleProfile& profile) override;
    core::Result<void> disconnect() override;
    core::Result<void> send_data(const std::vector<uint8_t>& data) override;

    // Simulation methods
    void simulate_device_discovered(const core::VehicleProfile& profile);
    void simulate_connection_success(const core::Capabilities& caps);
    // simulate_connection_failure and simulate_link_loss inherited from base

    // CAN bus simulation
    void send_can_frame(uint32_t can_id, const std::vector<uint8_t>& data);
    void register_can_callback(std::function<void(uint32_t, const std::vector<uint8_t>&)> callback);

private:
    core::VehicleProfile current_profile_;
    std::function<void(uint32_t, const std::vector<uint8_t>&)> can_callback_;
    std::thread simulation_thread_;
    std::mutex simulation_mutex_;
    std::condition_variable simulation_cv_;
    std::atomic<bool> stop_simulation_{true};
};

/**
 * Smart Cluster Resource Manager - Limited resources for cluster
 * Inherits from AndroidAutoResourceManager for shared Android Auto resource logic
 */
class SmartClusterResourceManager : public android_auto::AndroidAutoResourceManager {
public:
    SmartClusterResourceManager();
    ~SmartClusterResourceManager() override = default;

    // Cluster-specific: Priority-based resource allocation
    enum class Priority { SafetyCritical = 0, High = 1, Normal = 2, Low = 3 };
    core::Result<ResourceGrant> request_resource_with_priority(ResourceType type, const std::string& session_id, Priority priority);

    // Override base methods for priority-based resource tracking
    core::Result<ResourceGrant> request_resource(ResourceType type, const std::string& session_id) override;
    core::Result<void> release_resource(const std::string& token) override;
    bool is_resource_available(ResourceType type) const override;

private:
    struct ResourceInfo {
        ResourceType type;
        std::string token;
        std::string session_id;
        Priority priority;
        std::chrono::steady_clock::time_point granted_time;
    };

    mutable std::mutex mutex_;
    std::map<std::string, ResourceInfo> granted_resources_;
    std::map<ResourceType, int> resource_counts_;
};

/**
 * Smart Cluster Input Handler - Rotary, hardware keys (no touch typically)
 * Inherits from AndroidAutoInputHandler for shared Android Auto input logic
 */
class SmartClusterInputHandler : public android_auto::AndroidAutoInputHandler {
public:
    SmartClusterInputHandler();
    ~SmartClusterInputHandler() override = default;

    core::Result<void> send_input(const core::Event& event) override;
    core::Result<void> set_focus(bool focused) override;

    // Simulation methods
    void simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id = "");
    void simulate_hardware_key(uint32_t key_code, bool pressed, const std::string& session_id = "");
    void simulate_stalk_control(uint32_t stalk_id, int32_t position, const std::string& session_id = "");
};

/**
 * Smart Cluster UI Renderer - Tell-tale, gauge, navigation arrow templates
 * Inherits from AndroidAutoUiRenderer for shared Android Auto UI logic
 */
class SmartClusterUiRenderer : public android_auto::AndroidAutoUiRenderer {
public:
    SmartClusterUiRenderer();
    ~SmartClusterUiRenderer() override = default;

    core::Result<void> render_template(TemplateType type, const std::string& json_payload) override;
    core::Result<void> invalidate() override;

    // Cluster-specific template types
    enum class SCTemplateType {
        // Gauge cluster templates
        SpeedometerTemplate = 0,
        MediaTemplate = 1,
        FuelGaugeTemplate = 2,
        TemperatureGaugeTemplate = 3,
        // Tell-tale templates
        WarningLightsTemplate = 10,
        IndicatorLightsTemplate = 11,
        // Navigation
        NavigationArrowTemplate = 20,
        TurnByTurnTemplate = 21,
        // Info
        TripComputerTemplate = 30,
        DriverAssistTemplate = 31,
        // Base
        Custom = 100
    };

    SCTemplateType get_last_sc_template_type() const { return last_sc_template_type_; }
    std::string get_last_template_payload() const { return last_template_payload_; }

    // Direct gauge updates (bypasses template system for performance)
    core::Result<void> update_gauge_value(const std::string& gauge_name, float value, const std::string& unit = "");
    core::Result<void> set_warning_light(const std::string& light_name, bool active, const std::string& color = "amber");
    core::Result<void> set_navigation_arrow(const std::string& arrow_type, float distance_m);

private:
    TemplateType last_template_type_ = TemplateType::Custom;
    SCTemplateType last_sc_template_type_ = SCTemplateType::Custom;
    std::string last_template_payload_;
};

/**
 * Smart Cluster Capability Provider - Limited cluster capabilities
 * Inherits from AndroidAutoCapabilityProvider for shared Android Auto capability logic
 */
class SmartClusterCapabilityProvider : public android_auto::AndroidAutoCapabilityProvider {
public:
    SmartClusterCapabilityProvider();
    ~SmartClusterCapabilityProvider() override = default;
};

/**
 * Registration function for factory
 */
void register_smart_cluster_adapter();

} // namespace smart_cluster
} // namespace phone_projection

// Register the adapter
REGISTER_ADAPTER(phone_projection::smart_cluster::SmartClusterAdapter, smart_cluster);

namespace phone_projection {
namespace smart_cluster {

// Explicit registration function for static library linkage
inline void register_smart_cluster_adapter() {
    (void)sizeof(SmartClusterAdapter);
}

} // namespace smart_cluster
} // namespace phone_projection