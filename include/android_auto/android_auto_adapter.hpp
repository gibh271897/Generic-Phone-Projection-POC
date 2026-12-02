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
#include <algorithm>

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

    core::VehicleProfile current_profile_;
    std::thread simulation_thread_;
    std::mutex simulation_mutex_;
    std::condition_variable simulation_cv_;
    std::atomic<bool> stop_simulation_{true};
    core::Capabilities negotiated_;
};

/**
 * @brief Android Auto resource manager
 *
 * Manages Android Auto specific resources: audio focus, video surface, etc.
 */
class AndroidAutoResourceManager : public platform::ResourceManagerBase {
public:
    AndroidAutoResourceManager();
    ~AndroidAutoResourceManager() override;

    Result<core::IResourceManager::ResourceGrant> request_resource(core::IResourceManager::ResourceType type, const std::string& session_id) override;
};

/**
 * @brief Android Auto input handler
 *
 * Handles input event translation between middleware and Android Auto.
 * Simulates rotary, touch, keyboard, and voice input.
 */
class AndroidAutoInputHandler : public platform::InputHandlerBase {
public:
    AndroidAutoInputHandler();
    ~AndroidAutoInputHandler() override;

    Result<void> send_input(const core::Event& event) override;
    Result<void> set_focus(bool focused) override;

    // Simulate receiving input from Android Auto (for testing)
    void simulate_touch(float x, float y, core::TouchEvent::Action action, const std::string& session_id);
    void simulate_rotary(core::RotaryEvent::Action action, int32_t steps, const std::string& session_id);
    void simulate_key(uint32_t key_code, core::KeyEvent::Action action, const std::string& session_id);
    void simulate_voice(const std::string& transcript, float confidence, bool is_final, const std::string& session_id);
};

/**
 * @brief Android Auto UI renderer
 *
 * Handles template rendering for Android Auto's Car App Library.
 * Simulates template rendering to a virtual surface.
 */
class AndroidAutoUiRenderer : public platform::UiRendererBase {
public:
    AndroidAutoUiRenderer();
    ~AndroidAutoUiRenderer() override;

    Result<void> render_template(core::IUiRenderer::TemplateType type, const std::string& json_payload) override;
    Result<void> invalidate() override;

    core::IUiRenderer::TemplateType get_last_template_type() const;
    const std::string& get_last_template_payload() const;

private:
    core::IUiRenderer::TemplateType last_template_type_ = core::IUiRenderer::TemplateType::Custom;
    std::string last_template_payload_;
};

/**
 * @brief Android Auto capability provider
 *
 * Defines Android Auto specific capabilities and handles negotiation.
 */
class AndroidAutoCapabilityProvider : public platform::CapabilityProviderBase {
public:
    AndroidAutoCapabilityProvider();
    ~AndroidAutoCapabilityProvider() override;

    const core::Capabilities& get_capabilities() const override;
};

/**
 * @brief Android Auto platform adapter
 *
 * Main adapter class that composes all Android Auto components.
 * Designed as a base class for IVI and Smart Cluster variants.
 */
class AndroidAutoAdapter : public platform::PlatformAdapterBase {
public:
    AndroidAutoAdapter();
    ~AndroidAutoAdapter() override;

    Result<void> initialize([[maybe_unused]] const std::string& config) override;
    Result<void> shutdown() override;

protected:
    // Virtual method for derived classes to create their specific components
    virtual void create_components();

    // Initialize base capabilities - can be overridden by derived classes
    virtual void init_capabilities();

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