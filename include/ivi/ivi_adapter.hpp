/**
 * @file ivi_adapter.hpp
 * @brief IVI (In-Vehicle Infotainment) Mock Adapter
 *
 * Simulates a full infotainment head unit with:
 * - Navigation, media, phone, climate, settings apps
 * - Large touchscreen (1280x720+) with touch, rotary, voice, keyboard
 * - Multiple display zones
 * - Ethernet, USB, WiFi transports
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
namespace ivi {

// Forward declarations
class IVIConnectionManager;
class IVIResourceManager;
class IVIInputHandler;
class IVIUiRenderer;
class IVICapabilityProvider;

/**
 * IVI Adapter - Mock implementation for In-Vehicle Infotainment systems
 * Inherits from AndroidAutoAdapter as IVI is a variant of Android Auto with different limits
 */
class IVIAdapter : public android_auto::AndroidAutoAdapter {
public:
    IVIAdapter();
    ~IVIAdapter() override = default;

    // IPlatformAdapter interface
    core::Result<void> initialize(const std::string& config) override;
    core::Result<void> shutdown() override;

    // IVI-specific simulation methods
    void simulate_device_discovered(const core::VehicleProfile& profile);
    void simulate_connection_established(const core::Capabilities& caps);
    void simulate_authentication_result(bool success);
    void simulate_projection_started();
    void simulate_projection_stopped();
    void simulate_disconnection();

    // Getters for test access (implemented in .cpp)
    IVIConnectionManager* get_ivi_connection_manager();
    IVIResourceManager* get_ivi_resource_manager();
    IVIInputHandler* get_ivi_input_handler();
    IVIUiRenderer* get_ivi_ui_renderer();
    IVICapabilityProvider* get_ivi_capability_provider();

protected:
    // Override to create IVI-specific components
    void create_components() override;
    void init_capabilities() override;
};

/**
 * IVI Connection Manager - Simulates Ethernet/USB/WiFi connection to phone
 * Inherits from AndroidAutoConnectionManager for shared Android Auto connection logic
 */
class IVIConnectionManager : public android_auto::AndroidAutoConnectionManager {
public:
    IVIConnectionManager();
    ~IVIConnectionManager() override;

    core::Result<void> connect(const core::VehicleProfile& profile) override;
    core::Result<void> disconnect() override;
    core::Result<void> send_data(const std::vector<uint8_t>& data) override;

    // Simulation methods
    void simulate_device_discovered(const core::VehicleProfile& profile);
    void simulate_connection_success(const core::Capabilities& caps);
    // simulate_connection_failure and simulate_link_loss inherited from base

private:
    core::VehicleProfile current_profile_;
    std::thread simulation_thread_;
    std::mutex simulation_mutex_;
    std::condition_variable simulation_cv_;
    std::atomic<bool> stop_simulation_{true};
};

/**
 * IVI Resource Manager - Manages audio, video, navigation, input focus
 * Inherits from AndroidAutoResourceManager for shared Android Auto resource logic
 */
class IVIResourceManager : public android_auto::AndroidAutoResourceManager {
public:
    IVIResourceManager();
    ~IVIResourceManager() override = default;

    // IVI-specific: Multiple zones support
    struct ZoneResources {
        bool audio_focus = false;
        bool video_surface = false;
        bool navigation_focus = false;
        bool input_focus = false;
    };

    ZoneResources get_zone_resources(const std::string& zone_id) const;

    // Override base methods for multi-instance resource tracking
    core::Result<ResourceGrant> request_resource(ResourceType type, const std::string& session_id) override;
    core::Result<void> release_resource(const std::string& token) override;
    bool is_resource_available(ResourceType type) const override;

private:
    struct ResourceInfo {
        ResourceType type;
        std::string token;
        std::string session_id;
        std::string zone_id;  // IVI zones: "main", "passenger", "rear"
        std::chrono::steady_clock::time_point granted_time;
    };

    mutable std::mutex mutex_;
    std::map<std::string, ResourceInfo> granted_resources_;
    std::map<ResourceType, int> resource_counts_;  // Track available instances
};

/**
 * IVI Input Handler - Touch, rotary, keyboard, voice, hardware keys
 * Inherits from AndroidAutoInputHandler for shared Android Auto input logic
 */
class IVIInputHandler : public android_auto::AndroidAutoInputHandler {
public:
    IVIInputHandler();
    ~IVIInputHandler() override = default;

    core::Result<void> send_input(const core::Event& event) override;
    core::Result<void> set_focus(bool focused) override;

    // Simulation methods for testing
    void simulate_touch(float x, float y, core::TouchEvent::Action action, const std::string& session_id = "");
    void simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id = "");
    void simulate_key(uint32_t key_code, core::KeyEvent::Action action, const std::string& session_id = "");
    void simulate_voice(const std::string& transcript, float confidence, bool is_final, const std::string& session_id = "");
    void simulate_hardware_key(uint32_t key_code, bool pressed, const std::string& session_id = "");

private:
    bool focused_ = false;
};

/**
 * IVI UI Renderer - Templates for navigation, media, phone, climate, settings
 * Inherits from AndroidAutoUiRenderer for shared Android Auto UI logic
 */
class IVIUiRenderer : public android_auto::AndroidAutoUiRenderer {
public:
    IVIUiRenderer();
    ~IVIUiRenderer() override = default;

    core::Result<void> render_template(TemplateType type, const std::string& json_payload) override;
    core::Result<void> invalidate() override;

    // IVI-specific template types (extends base)
    enum class IVITemplateType {
        NavigationTemplate = 0,
        MediaTemplate = 1,
        PhoneTemplate = 2,
        ClimateTemplate = 3,
        SettingsTemplate = 4,
        HomeTemplate = 5,
        AppLauncherTemplate = 6,
        SplitScreenTemplate = 7,
        // Base types
        MessageTemplate = 10,
        SignInTemplate = 11,
        LongMessageTemplate = 12,
        ListTemplate = 13,
        GridTemplate = 14,
        PaneTemplate = 15,
        SearchTemplate = 16,
        Custom = 100
    };

    IVITemplateType get_last_ivi_template_type() const { return last_ivi_template_type_; }
    std::string get_last_template_payload() const { return last_template_payload_; }

    // Multi-zone rendering
    core::Result<void> render_to_zone(const std::string& zone_id, TemplateType type, const std::string& json_payload);

private:
    TemplateType last_template_type_ = TemplateType::Custom;
    IVITemplateType last_ivi_template_type_ = IVITemplateType::Custom;
    std::string last_template_payload_;
    uint32_t surface_width_ = 1280;
    uint32_t surface_height_ = 720;
    std::map<std::string, std::pair<uint32_t, uint32_t>> zone_sizes_;
};

/**
 * IVI Capability Provider - Full infotainment capabilities
 * Inherits from AndroidAutoCapabilityProvider for shared Android Auto capability logic
 */
class IVICapabilityProvider : public android_auto::AndroidAutoCapabilityProvider {
public:
    IVICapabilityProvider();
    ~IVICapabilityProvider() override = default;
};

/**
 * Registration function for factory
 */
void register_ivi_adapter();

} // namespace ivi
} // namespace phone_projection

// Register the adapter
REGISTER_ADAPTER(phone_projection::ivi::IVIAdapter, ivi);

namespace phone_projection {
namespace ivi {

// Explicit registration function for static library linkage
inline void register_ivi_adapter() {
    (void)sizeof(IVIAdapter);
}

} // namespace ivi
} // namespace phone_projection