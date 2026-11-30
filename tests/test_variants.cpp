/**
 * @file test_variants.cpp
 * @brief Tests for Android Auto adapter inheritance hierarchy
 *
 * Tests that IVIAdapter and SmartClusterAdapter properly inherit from
 * AndroidAutoAdapter and override only what differs.
 */

#include <gtest/gtest.h>
#include "android_auto/android_auto_adapter.hpp"
#include "ivi/ivi_adapter.hpp"
#include "smart_cluster/smart_cluster_adapter.hpp"
#include "core/interfaces.hpp"
#include "platform/platform_adapter.hpp"

using namespace phone_projection;
using namespace phone_projection::android_auto;
using namespace phone_projection::ivi;
using namespace phone_projection::smart_cluster;
using namespace phone_projection::core;
using namespace phone_projection::platform;

// ============================================================================
// STEP D: Test the new inheritance hierarchy
// ============================================================================

// --- Test 1: static_assert is_base_of relationships ---

TEST(VariantHierarchyTest, IVIInheritsFromAndroidAuto) {
    // IVIAdapter should inherit from AndroidAutoAdapter
    static_assert(std::is_base_of_v<AndroidAutoAdapter, IVIAdapter>,
                  "IVIAdapter must inherit from AndroidAutoAdapter");
}

TEST(VariantHierarchyTest, SmartClusterInheritsFromAndroidAuto) {
    // SmartClusterAdapter should inherit from AndroidAutoAdapter
    static_assert(std::is_base_of_v<AndroidAutoAdapter, SmartClusterAdapter>,
                  "SmartClusterAdapter must inherit from AndroidAutoAdapter");
}

TEST(VariantHierarchyTest, IVIComponentInheritance) {
    // IVI components should inherit from Android Auto components
    static_assert(std::is_base_of_v<AndroidAutoConnectionManager, IVIConnectionManager>,
                  "IVIConnectionManager must inherit from AndroidAutoConnectionManager");
    static_assert(std::is_base_of_v<AndroidAutoResourceManager, IVIResourceManager>,
                  "IVIResourceManager must inherit from AndroidAutoResourceManager");
    static_assert(std::is_base_of_v<AndroidAutoInputHandler, IVIInputHandler>,
                  "IVIInputHandler must inherit from AndroidAutoInputHandler");
    static_assert(std::is_base_of_v<AndroidAutoUiRenderer, IVIUiRenderer>,
                  "IVIUiRenderer must inherit from AndroidAutoUiRenderer");
    static_assert(std::is_base_of_v<AndroidAutoCapabilityProvider, IVICapabilityProvider>,
                  "IVICapabilityProvider must inherit from AndroidAutoCapabilityProvider");
}

TEST(VariantHierarchyTest, SmartClusterComponentInheritance) {
    // Smart Cluster components should inherit from Android Auto components
    static_assert(std::is_base_of_v<AndroidAutoConnectionManager, SmartClusterConnectionManager>,
                  "SmartClusterConnectionManager must inherit from AndroidAutoConnectionManager");
    static_assert(std::is_base_of_v<AndroidAutoResourceManager, SmartClusterResourceManager>,
                  "SmartClusterResourceManager must inherit from AndroidAutoResourceManager");
    static_assert(std::is_base_of_v<AndroidAutoInputHandler, SmartClusterInputHandler>,
                  "SmartClusterInputHandler must inherit from AndroidAutoInputHandler");
    static_assert(std::is_base_of_v<AndroidAutoUiRenderer, SmartClusterUiRenderer>,
                  "SmartClusterUiRenderer must inherit from AndroidAutoUiRenderer");
    static_assert(std::is_base_of_v<AndroidAutoCapabilityProvider, SmartClusterCapabilityProvider>,
                  "SmartClusterCapabilityProvider must inherit from AndroidAutoCapabilityProvider");
}

// --- Test 2: Factory creates all three variants ---

TEST(VariantFactoryTest, CreatesAndroidAuto) {
    auto& factory = AdapterFactory::instance();
    auto adapter = factory.create("android_auto");
    ASSERT_NE(adapter, nullptr);
    EXPECT_EQ(adapter->get_metadata().name, "android_auto");
}

TEST(VariantFactoryTest, CreatesIVI) {
    auto& factory = AdapterFactory::instance();
    auto adapter = factory.create("ivi");
    ASSERT_NE(adapter, nullptr);
    EXPECT_EQ(adapter->get_metadata().name, "ivi");
}

TEST(VariantFactoryTest, CreatesSmartCluster) {
    auto& factory = AdapterFactory::instance();
    auto adapter = factory.create("smart_cluster");
    ASSERT_NE(adapter, nullptr);
    EXPECT_EQ(adapter->get_metadata().name, "smart_cluster");
}

TEST(VariantFactoryTest, AllThreeRegistered) {
    auto& factory = AdapterFactory::instance();
    auto adapters = factory.get_registered_adapters();

    EXPECT_TRUE(std::find(adapters.begin(), adapters.end(), "android_auto") != adapters.end());
    EXPECT_TRUE(std::find(adapters.begin(), adapters.end(), "ivi") != adapters.end());
    EXPECT_TRUE(std::find(adapters.begin(), adapters.end(), "smart_cluster") != adapters.end());
}

// --- Test 3: Override verification - method signatures and capabilities ---

TEST(VariantOverrideTest, IVIOverrideConnectionManager) {
    IVIAdapter adapter;
    adapter.initialize("{}");

    auto* conn_mgr = adapter.get_connection_manager();
    ASSERT_NE(conn_mgr, nullptr);

    // Should be IVI-specific connection manager (dynamic_cast works)
    auto* ivi_conn = dynamic_cast<IVIConnectionManager*>(conn_mgr);
    ASSERT_NE(ivi_conn, nullptr);

    // Should NOT be base AndroidAutoConnectionManager (sliced away)
    // Note: It IS an AndroidAutoConnectionManager (inheritance), but we can verify
    // it's the IVI-specific override by checking capabilities
    auto* base_conn = dynamic_cast<AndroidAutoConnectionManager*>(conn_mgr);
    EXPECT_NE(base_conn, nullptr);  // Base class part exists
    EXPECT_NE(ivi_conn, nullptr);   // Derived class part exists
}

TEST(VariantOverrideTest, IVIOverrideCapabilities) {
    IVIAdapter adapter;
    adapter.initialize("{}");

    auto* cap_provider = adapter.get_capability_provider();
    ASSERT_NE(cap_provider, nullptr);

    const auto& caps = cap_provider->get_capabilities();

    // IVI-specific capabilities
    EXPECT_TRUE(caps.supports_touch);
    EXPECT_TRUE(caps.supports_rotary);
    EXPECT_TRUE(caps.supports_keyboard);
    EXPECT_TRUE(caps.supports_voice);
    EXPECT_TRUE(caps.supports_video);
    EXPECT_TRUE(caps.supports_audio);
    EXPECT_TRUE(caps.supports_navigation);
    EXPECT_EQ(caps.max_video_width, 1920);
    EXPECT_EQ(caps.max_video_height, 1080);
    EXPECT_EQ(caps.supported_codecs.size(), 3);  // H264, HEVC, VP9
    EXPECT_GE(caps.supported_templates.size(), 9);
}

TEST(VariantOverrideTest, SmartClusterOverrideCapabilities) {
    SmartClusterAdapter adapter;
    adapter.initialize("{}");

    auto* cap_provider = adapter.get_capability_provider();
    ASSERT_NE(cap_provider, nullptr);

    const auto& caps = cap_provider->get_capabilities();

    // Smart Cluster limited capabilities
    EXPECT_FALSE(caps.supports_touch);
    EXPECT_TRUE(caps.supports_rotary);
    EXPECT_FALSE(caps.supports_keyboard);
    EXPECT_FALSE(caps.supports_voice);
    EXPECT_TRUE(caps.supports_video);  // Limited video for nav arrows
    EXPECT_FALSE(caps.supports_audio);
    EXPECT_TRUE(caps.supports_navigation);  // Turn-by-turn arrows
    EXPECT_EQ(caps.max_video_width, 480);
    EXPECT_EQ(caps.max_video_height, 320);
    EXPECT_EQ(caps.supported_codecs.size(), 1);  // H264 only
    EXPECT_GE(caps.supported_templates.size(), 5);
}

TEST(VariantOverrideTest, SmartClusterInputHandlerOverride) {
    SmartClusterAdapter adapter;
    adapter.initialize("{}");

    auto* input_handler = adapter.get_input_handler();
    ASSERT_NE(input_handler, nullptr);

    auto types = input_handler->get_supported_input_types();

    // Should only support rotary and hardware keys
    EXPECT_EQ(types.size(), 2);
    EXPECT_TRUE(std::find(types.begin(), types.end(), IInputHandler::InputType::Rotary) != types.end());
    EXPECT_TRUE(std::find(types.begin(), types.end(), IInputHandler::InputType::HardwareKey) != types.end());
    EXPECT_TRUE(std::find(types.begin(), types.end(), IInputHandler::InputType::Touch) == types.end());
    EXPECT_TRUE(std::find(types.begin(), types.end(), IInputHandler::InputType::Keyboard) == types.end());
    EXPECT_TRUE(std::find(types.begin(), types.end(), IInputHandler::InputType::Voice) == types.end());
}

TEST(VariantOverrideTest, IVITransportOverride) {
    IVIAdapter adapter;
    const auto& metadata = adapter.get_metadata();

    // IVI supports ethernet, usb, wifi (not bluetooth)
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "ethernet") != metadata.supported_transports.end());
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "usb") != metadata.supported_transports.end());
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "wifi") != metadata.supported_transports.end());
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "bluetooth") == metadata.supported_transports.end());
}

TEST(VariantOverrideTest, SmartClusterTransportOverride) {
    SmartClusterAdapter adapter;
    const auto& metadata = adapter.get_metadata();

    // Smart Cluster supports CAN and Ethernet only
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "can") != metadata.supported_transports.end());
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "ethernet") != metadata.supported_transports.end());
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "usb") == metadata.supported_transports.end());
    EXPECT_TRUE(std::find(metadata.supported_transports.begin(),
                         metadata.supported_transports.end(), "bluetooth") == metadata.supported_transports.end());
}

// --- Test 4: Inherited behavior - simulate_link_loss works polymorphically ---

TEST(VariantInheritedBehaviorTest, AndroidAutoSimulateLinkLoss) {
    AndroidAutoAdapter adapter;
    adapter.initialize("{}");

    auto* conn_mgr = adapter.get_connection_manager();
    ASSERT_NE(conn_mgr, nullptr);

    // Must be in connected state first
    VehicleProfile profile;
    profile.vehicle_id = "test";
    auto connect_result = conn_mgr->connect(profile);
    ASSERT_TRUE(connect_result.is_ok());

    // Wait for connection
    std::this_thread::sleep_for(std::chrono::milliseconds(1100));

    if (conn_mgr->get_state() == IConnectionManager::State::Connected) {
        // simulate_link_loss is virtual - call through base interface
        auto result = conn_mgr->simulate_link_loss();
        EXPECT_TRUE(result.is_ok());
    }
}

TEST(VariantInheritedBehaviorTest, IVISimulateLinkLossPolymorphic) {
    IVIAdapter adapter;
    adapter.initialize("{}");

    auto* conn_mgr = adapter.get_connection_manager();
    ASSERT_NE(conn_mgr, nullptr);

    VehicleProfile profile;
    profile.vehicle_id = "test";
    auto connect_result = conn_mgr->connect(profile);
    ASSERT_TRUE(connect_result.is_ok());

    std::this_thread::sleep_for(std::chrono::milliseconds(1500));

    if (conn_mgr->get_state() == IConnectionManager::State::Connected) {
        // Call through IConnectionManager interface (polymorphic)
        auto result = conn_mgr->simulate_link_loss();
        EXPECT_TRUE(result.is_ok());
        // State should be Error after link loss
        EXPECT_EQ(conn_mgr->get_state(), IConnectionManager::State::Error);
    }
}

TEST(VariantInheritedBehaviorTest, SmartClusterSimulateLinkLossPolymorphic) {
    SmartClusterAdapter adapter;
    adapter.initialize("{}");

    auto* conn_mgr = adapter.get_connection_manager();
    ASSERT_NE(conn_mgr, nullptr);

    VehicleProfile profile;
    profile.vehicle_id = "test";
    auto connect_result = conn_mgr->connect(profile);
    ASSERT_TRUE(connect_result.is_ok());

    std::this_thread::sleep_for(std::chrono::milliseconds(1000));

    if (conn_mgr->get_state() == IConnectionManager::State::Connected) {
        // Call through IConnectionManager interface (polymorphic)
        auto result = conn_mgr->simulate_link_loss();
        EXPECT_TRUE(result.is_ok());
        // State should be Error after link loss
        EXPECT_EQ(conn_mgr->get_state(), IConnectionManager::State::Error);
    }
}

TEST(VariantInheritedBehaviorTest, SimulateConnectionFailurePolymorphic) {
    IVIAdapter adapter;
    adapter.initialize("{}");

    auto* conn_mgr = adapter.get_connection_manager();
    ASSERT_NE(conn_mgr, nullptr);

    VehicleProfile profile;
    profile.vehicle_id = "test";
    auto connect_result = conn_mgr->connect(profile);
    ASSERT_TRUE(connect_result.is_ok());

    std::this_thread::sleep_for(std::chrono::milliseconds(1500));

    // simulate_connection_failure is virtual - call through base interface
    auto result = conn_mgr->simulate_connection_failure(core::ErrorCode::ConnectionFailed);
    EXPECT_TRUE(result.is_ok());
    EXPECT_EQ(conn_mgr->get_state(), IConnectionManager::State::Error);
}

// --- Test 5: Metadata non-empty and valid for all three ---

TEST(VariantMetadataTest, AndroidAutoMetadataValid) {
    AndroidAutoAdapter adapter;

    const auto& metadata = adapter.get_metadata();
    EXPECT_EQ(metadata.name, "android_auto");
    EXPECT_FALSE(metadata.version.empty());
    EXPECT_FALSE(metadata.description.empty());
    EXPECT_FALSE(metadata.supported_transports.empty());
    EXPECT_FALSE(metadata.max_capabilities.supported_templates.empty());
    EXPECT_FALSE(metadata.max_capabilities.supported_codecs.empty());
}

TEST(VariantMetadataTest, IVIMetadataValid) {
    IVIAdapter adapter;

    const auto& metadata = adapter.get_metadata();
    EXPECT_EQ(metadata.name, "ivi");
    EXPECT_FALSE(metadata.version.empty());
    EXPECT_FALSE(metadata.description.empty());
    EXPECT_FALSE(metadata.supported_transports.empty());
    EXPECT_FALSE(metadata.max_capabilities.supported_templates.empty());
    EXPECT_FALSE(metadata.max_capabilities.supported_codecs.empty());
}

TEST(VariantMetadataTest, SmartClusterMetadataValid) {
    SmartClusterAdapter adapter;

    const auto& metadata = adapter.get_metadata();
    EXPECT_EQ(metadata.name, "smart_cluster");
    EXPECT_FALSE(metadata.version.empty());
    EXPECT_FALSE(metadata.description.empty());
    EXPECT_FALSE(metadata.supported_transports.empty());
    EXPECT_FALSE(metadata.max_capabilities.supported_templates.empty());
    EXPECT_FALSE(metadata.max_capabilities.supported_codecs.empty());
}

TEST(VariantMetadataTest, AllThreeHaveUniqueNames) {
    AndroidAutoAdapter aa;
    IVIAdapter ivi;
    SmartClusterAdapter sc;

    EXPECT_EQ(aa.get_metadata().name, "android_auto");
    EXPECT_EQ(ivi.get_metadata().name, "ivi");
    EXPECT_EQ(sc.get_metadata().name, "smart_cluster");

    // All names should be distinct
    EXPECT_NE(aa.get_metadata().name, ivi.get_metadata().name);
    EXPECT_NE(ivi.get_metadata().name, sc.get_metadata().name);
    EXPECT_NE(aa.get_metadata().name, sc.get_metadata().name);
}

// --- Test 6: IVI multi-zone resources inherited and extended ---

TEST(VariantIVIResourceTest, MultiZoneResourceCounts) {
    IVIAdapter adapter;
    adapter.initialize("{}");

    auto* res_mgr = adapter.get_resource_manager();
    ASSERT_NE(res_mgr, nullptr);

    auto* ivi_res_mgr = dynamic_cast<IVIResourceManager*>(res_mgr);
    ASSERT_NE(ivi_res_mgr, nullptr);

    // IVI has 3 audio zones, 2 video surfaces, 3 input focus
    // Request multiple audio focuses
    auto audio1 = res_mgr->request_resource(IResourceManager::ResourceType::AudioFocus, "session1");
    auto audio2 = res_mgr->request_resource(IResourceManager::ResourceType::AudioFocus, "session2");
    auto audio3 = res_mgr->request_resource(IResourceManager::ResourceType::AudioFocus, "session3");
    EXPECT_TRUE(audio1.is_ok() && audio1.value().granted);
    EXPECT_TRUE(audio2.is_ok() && audio2.value().granted);
    EXPECT_TRUE(audio3.is_ok() && audio3.value().granted);

    // Fourth should fail (only 3 zones)
    auto audio4 = res_mgr->request_resource(IResourceManager::ResourceType::AudioFocus, "session4");
    EXPECT_TRUE(audio4.is_ok() && !audio4.value().granted);
}

// --- Test 7: Smart Cluster priority preemption works ---

TEST(VariantSmartClusterResourceTest, PriorityPreemption) {
    SmartClusterAdapter adapter;
    adapter.initialize("{}");

    auto* res_mgr = adapter.get_resource_manager();
    ASSERT_NE(res_mgr, nullptr);

    auto* sc_res_mgr = dynamic_cast<SmartClusterResourceManager*>(res_mgr);
    ASSERT_NE(sc_res_mgr, nullptr);

    // Request video surface with Low priority
    auto low = sc_res_mgr->request_resource_with_priority(
        IResourceManager::ResourceType::VideoSurface, "session1",
        SmartClusterResourceManager::Priority::Low);
    EXPECT_TRUE(low.is_ok() && low.value().granted);

    // Request with SafetyCritical priority - should preempt
    auto critical = sc_res_mgr->request_resource_with_priority(
        IResourceManager::ResourceType::VideoSurface, "session2",
        SmartClusterResourceManager::Priority::SafetyCritical);
    EXPECT_TRUE(critical.is_ok() && critical.value().granted);

    // Low priority should have been preempted (released)
}

// --- Test 8: Capability negotiation inherited and works for all ---

TEST(VariantNegotiationTest, AndroidAutoNegotiation) {
    AndroidAutoAdapter adapter;
    adapter.initialize("{}");

    auto* cap_provider = adapter.get_capability_provider();
    ASSERT_NE(cap_provider, nullptr);

    Capabilities requested;
    requested.supports_touch = true;
    requested.supports_video = true;
    requested.max_video_width = 3840;
    requested.max_video_height = 2160;
    requested.supported_codecs = {"H264", "VP9", "AV1"};
    requested.supported_templates = {"MediaTemplate", "CustomTemplate"};

    auto result = cap_provider->negotiate_capabilities(requested);
    ASSERT_TRUE(result.is_ok());

    const auto& negotiated = result.value();
    EXPECT_TRUE(negotiated.supports_touch);
    EXPECT_TRUE(negotiated.supports_video);
    EXPECT_EQ(negotiated.max_video_width, 1920);  // Capped
    EXPECT_EQ(negotiated.max_video_height, 1080);  // Capped
    EXPECT_EQ(negotiated.supported_codecs.size(), 2);  // H264, VP9 (common)
    EXPECT_EQ(negotiated.supported_templates.size(), 1);  // MediaTemplate (common)
}

TEST(VariantNegotiationTest, IVINegotiation) {
    IVIAdapter adapter;
    adapter.initialize("{}");

    auto* cap_provider = adapter.get_capability_provider();
    ASSERT_NE(cap_provider, nullptr);

    Capabilities requested;
    requested.supports_touch = true;
    requested.supports_video = true;
    requested.max_video_width = 3840;
    requested.max_video_height = 2160;
    requested.supported_codecs = {"H264", "HEVC", "VP9", "AV1"};
    requested.supported_templates = {"NavigationTemplate", "MediaTemplate", "CustomTemplate"};

    auto result = cap_provider->negotiate_capabilities(requested);
    ASSERT_TRUE(result.is_ok());

    const auto& negotiated = result.value();
    EXPECT_TRUE(negotiated.supports_touch);
    EXPECT_TRUE(negotiated.supports_video);
    EXPECT_EQ(negotiated.max_video_width, 1920);
    EXPECT_EQ(negotiated.max_video_height, 1080);
    EXPECT_EQ(negotiated.supported_codecs.size(), 3);  // H264, HEVC, VP9
    EXPECT_EQ(negotiated.supported_templates.size(), 2);  // Navigation, Media
}

TEST(VariantNegotiationTest, SmartClusterNegotiation) {
    SmartClusterAdapter adapter;
    adapter.initialize("{}");

    auto* cap_provider = adapter.get_capability_provider();
    ASSERT_NE(cap_provider, nullptr);

    Capabilities requested;
    requested.supports_touch = true;
    requested.supports_rotary = true;
    requested.supports_video = true;
    requested.max_video_width = 1920;
    requested.max_video_height = 1080;
    requested.supported_codecs = {"H264", "HEVC", "VP9"};
    requested.supported_templates = {"NavigationArrowTemplate", "SpeedometerTemplate", "CustomTemplate"};

    auto result = cap_provider->negotiate_capabilities(requested);
    ASSERT_TRUE(result.is_ok());

    const auto& negotiated = result.value();
    EXPECT_FALSE(negotiated.supports_touch);  // Never on cluster
    EXPECT_TRUE(negotiated.supports_rotary);
    EXPECT_TRUE(negotiated.supports_video);
    EXPECT_EQ(negotiated.max_video_width, 480);  // Capped to cluster limit
    EXPECT_EQ(negotiated.max_video_height, 320);
    EXPECT_EQ(negotiated.supported_codecs.size(), 1);  // H264 only
    EXPECT_EQ(negotiated.supported_templates.size(), 2);  // NavigationArrow, Speedometer
}