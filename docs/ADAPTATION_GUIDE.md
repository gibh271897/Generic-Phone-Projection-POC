# Phone Projection Middleware - Adaptation Guide

## Overview

This document describes how to adapt the Generic Phone Projection Middleware to different automotive projection platforms. The middleware is designed with a clear separation between platform-agnostic core functionality and platform-specific adapters.

## Architecture Recap

```
┌─────────────────────────────────────────────────────────────┐
│                    Application Layer                        │
├─────────────────────────────────────────────────────────────┤
│                  Middleware Core (Platform-Agnostic)        │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐            │
│  │  Session    │ │  Lifecycle  │ │   Event     │            │
│  │  Manager    │ │  Manager    │ │  Router     │            │
│  └──────┬──────┘ └──────┬──────┘ └──────┬──────┘            │ 
│         │               │               │                   │
├─────────┼───────────────┼───────────────┼───────────────────┤
│         ▼               ▼               ▼                   │
│  ┌──────────────────────────────────────────────────────┐   │
│  │           IPlatformAdapter (Abstract Interface)      │   │
│  ├──────────┬──────────┬──────────┬──────────┬──────────┤   │
│  │Connect...│Resource..│  Input   │   UI     │Capability│   │
│  │  Mgr     │  Mgr     │ Handler  │ Renderer │Provider  │   │
│  └──────────┴──────────┴──────────┴──────────┴──────────┘   │
└─────────────────────────────────────────────────────────────┘
         │               │               │               │
         ▼               ▼               ▼               ▼
┌─────────────────────────────────────────────────────────────┐
│              Platform Adapter Implementations               │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐         │
│  │ Android Auto │ │     IVI      │ │Smart Cluster │         │
│  │   Adapter    │ │    Adapter   │ │   Adapter    │         │
│  └──────────────┘ └──────────────┘ └──────────────┘         │
└─────────────────────────────────────────────────────────────┘
```
*CarPlay adapter is a future extension - not included in this PoC

## Creating a New Platform Adapter

### 1. Implement the Adapter Class

Create a new class inheriting from `PlatformAdapterBase`:

```cpp
// include/my_platform/my_platform_adapter.hpp
#include "platform/platform_adapter.hpp"

namespace phone_projection {
namespace my_platform {

class MyPlatformAdapter : public platform::PlatformAdapterBase {
public:
    MyPlatformAdapter() {
        metadata_.name = "my_platform";
        metadata_.version = "1.0.0";
        metadata_.description = "My Platform Projection Adapter";
        metadata_.supported_transports = {"usb", "wifi"};
        
        // Define platform capabilities
        capabilities_.supports_touch = true;
        capabilities_.supports_rotary = false;
        // ... etc
        
        // Create component implementations
        connection_manager_ = std::make_unique<MyConnectionManager>();
        resource_manager_ = std::make_unique<MyResourceManager>();
        input_handler_ = std::make_unique<MyInputHandler>();
        ui_renderer_ = std::make_unique<MyUiRenderer>();
        capability_provider_ = std::make_unique<MyCapabilityProvider>();
    }
    
    Result<void> initialize(const std::string& config) override {
        // Parse config, initialize platform SDK
        return Result<void>();
    }
    
    Result<void> shutdown() override {
        // Cleanup platform SDK
        return Result<void>();
    }
};

} // namespace my_platform
} // namespace phone_projection

// Register the adapter
REGISTER_ADAPTER(phone_projection::my_platform::MyPlatformAdapter, my_platform)
```

### 2. Implement Component Interfaces

Each component must implement the corresponding interface:

#### Connection Manager (`IConnectionManager`)

```cpp
class MyConnectionManager : public platform::ConnectionManagerBase {
public:
    Result<void> connect(const VehicleProfile& profile) override {
        // 1. Initialize transport (USB/WiFi/Bluetooth)
        // 2. Perform platform-specific handshake
        // 3. Start data receive loop
        // 4. Update state to Connected
        return Result<void>();
    }
    
    Result<void> disconnect() override {
        // 1. Stop data receive loop
        // 2. Send disconnect notification
        // 3. Close transport
        // 4. Update state to Disconnected
        return Result<void>();
    }
    
    Result<void> send_data(const std::vector<uint8_t>& data) override {
        // Serialize and send via transport
        return Result<void>();
    }
};
```

Key responsibilities:
- Transport initialization (USB, Bluetooth, WiFi)
- Protocol handshake
- Data framing/deframing
- Connection state management
- Reconnection logic

#### Resource Manager (`IResourceManager`)

```cpp
class MyResourceManager : public platform::ResourceManagerBase {
public:
    Result<ResourceGrant> request_resource(ResourceType type, 
                                            const std::string& session_id) override {
        // Platform-specific resource acquisition
        // e.g., Audio focus via platform audio policy
        //       Video surface via platform compositor
        return ResourceManagerBase::request_resource(type, session_id);
    }
};
```

Key responsibilities:
- Audio focus management (ducking, pause, resume)
- Video surface allocation (composition, scaling)
- Input focus (keyboard, rotary, touch)
- Navigation focus (turn-by-turn priority)

#### Input Handler (`IInputHandler`)

```cpp
class MyInputHandler : public platform::InputHandlerBase {
public:
    Result<void> send_input(const Event& event) override {
        // Translate middleware event to platform format
        switch (event.type) {
            case EventType::TouchDown:
            case EventType::TouchUp:
            case EventType::TouchMove:
                send_touch_event(static_cast<const TouchEvent&>(event));
                break;
            case EventType::RotaryClockwise:
            case EventType::RotaryCounterClockwise:
                send_rotary_event(static_cast<const RotaryEvent&>(event));
                break;
            // ... etc
        }
        return Result<void>();
    }
    
    Result<void> set_focus(bool focused) override {
        // Notify platform of focus change
        return Result<void>();
    }
};
```

Key responsibilities:
- Event translation (middleware → platform)
- Input focus management
- Platform-specific input injection
- Supported input type declaration

#### UI Renderer (`IUiRenderer`)

```cpp
class MyUiRenderer : public platform::UiRendererBase {
public:
    Result<void> render_template(TemplateType type, 
                                  const std::string& json_payload) override {
        // Convert template to platform format
        // e.g., Android Auto: Car App Library templates
        //       CarPlay: CarPlay UI templates
        //       Custom: Proprietary layout system
        return Result<void>();
    }
};
```

Key responsibilities:
- Template system mapping
- Surface management
- Rendering pipeline integration
- Layout adaptation

#### Capability Provider (`ICapabilityProvider`)

```cpp
class MyCapabilityProvider : public platform::CapabilityProviderBase {
public:
    MyCapabilityProvider() {
        capabilities_.supports_touch = true;
        capabilities_.supports_rotary = false;
        capabilities_.supports_voice = true;
        // ... define all capabilities
        capabilities_.supported_codecs = {"H264", "VP9"};
        capabilities_.supported_templates = {"MediaTemplate", "ListTemplate"};
    }
};
```

Key responsibilities:
- Declare platform capabilities
- Handle capability negotiation
- Version compatibility checking

### 3. Build Integration

Add to `src/my_platform/CMakeLists.txt`:

```cmake
add_library(pp_my_platform STATIC
    my_platform_adapter.cpp
    my_connection_manager.cpp
    my_resource_manager.cpp
    my_input_handler.cpp
    my_ui_renderer.cpp
    my_capability_provider.cpp
)

target_include_directories(pp_my_platform
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/../include>
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}
)

target_link_libraries(pp_my_platform
    PUBLIC
        pp_common
        pp_platform
        pp_core
)

# Add to main build
# In src/CMakeLists.txt:
# add_subdirectory(my_platform)
```

### 4. Register the Adapter

The `REGISTER_ADAPTER` macro automatically registers your adapter with the factory. Ensure the source file is compiled and linked.

## Platform-Specific Considerations

### Android Auto (Reference Implementation - This PoC)

| Aspect | Implementation Detail |
|--------|----------------------|
| **Transport** | USB (ADB-like) or Bluetooth (PAN) |
| **Protocol** | Proprietary binary protocol over transport |
| **UI Model** | Car App Library (template-based) |
| **Audio** | Media session + audio focus |
| **Video** | SurfaceTexture/SurfaceView composition |
| **Input** | Rotary, touch, keyboard, voice |
| **Safety** | Driver distraction API (UX restrictions) |



### Proprietary IVI Systems 

| Aspect | Implementation Detail |
|--------|----------------------|
| **Transport** | Vendor-specific (Ethernet, CAN, custom) |
| **Protocol** | Vendor-defined (often protobuf/flatbuffers) |
| **UI Model** | Custom (Qt, Flutter, native, HTML) |
| **Audio** | Vendor audio framework (PipeWire, PulseAudio, custom) |
| **Video** | Vendor compositor (Wayland, SurfaceFlinger, custom) |
| **Input** | Vendor input system (libinput, custom) |

### Smart Cluster / Instrument Cluster 

| Aspect | Implementation Detail |
|--------|----------------------|
| **Transport** | CAN, Ethernet, FlexRay |
| **Protocol** | ASAM XCP, SOME/IP, vendor-specific |
| **UI Model** | Tell-tales, gauges, minimal templates |
| **Safety** | ISO 26262 ASIL-B/D |
| **Latency** | < 50ms end-to-end |
| **Priority** | Safety-critical path |

## Configuration for New Platforms

Add platform configuration to JSON config:

```json
{
  "platform_configs": {
    "my_platform": {
      "transport": "usb",
      "vendor_id": "0x1234",
      "product_id": "0x5678",
      "firmware_version": "2.0.0",
      "enable_feature_x": "true",
      "custom_parameter": "value"
    }
  }
}
```

Access in adapter:
```cpp
Result<void> MyPlatformAdapter::initialize(const std::string& config) {
    auto json = nlohmann::json::parse(config);
    std::string transport = json.value("transport", "usb");
    // ...
}
```

## Testing New Adapters

### Unit Tests

```cpp
// tests/test_my_platform_adapter.cpp
#include <gtest/gtest.h>
#include "my_platform/my_platform_adapter.hpp"

TEST(MyPlatformAdapterTest, Initialization) {
    auto adapter = std::make_unique<MyPlatformAdapter>();
    auto result = adapter->initialize("{}");
    EXPECT_TRUE(result.is_ok());
}

TEST(MyPlatformAdapterTest, ConnectionLifecycle) {
    auto adapter = std::make_unique<MyPlatformAdapter>();
    adapter->initialize("{}");
    
    VehicleProfile profile = create_test_profile();
    auto conn_result = adapter->get_connection_manager()->connect(profile);
    EXPECT_TRUE(conn_result.is_ok());
    
    // Wait for connection
    // ...
    
    auto disc_result = adapter->get_connection_manager()->disconnect();
    EXPECT_TRUE(disc_result.is_ok());
}
```

### Integration Tests

```cpp
// tests/integration/test_my_platform_integration.cpp
TEST(MyPlatformIntegration, FullSession) {
    auto middleware = create_projection_middleware();
    middleware->lifecycle_manager()->load_adapter("my_platform");
    middleware->lifecycle_manager()->set_active_adapter("my_platform");
    
    VehicleProfile profile = create_test_profile();
    auto session = middleware->create_and_connect_session(profile);
    EXPECT_TRUE(session.is_ok());
    
    // Test resource requests
    auto audio = middleware->session_manager()->request_audio_focus(session.value());
    EXPECT_TRUE(audio.is_ok());
    
    // Test input injection
    // ...
    
    middleware->session_manager()->disconnect(session.value());
}
```

## Migration Checklist

When porting to a new platform:

- [ ] Study platform SDK/documentation
- [ ] Define capability matrix
- [ ] Implement `IConnectionManager` (transport + protocol)
- [ ] Implement `IResourceManager` (audio, video, input, nav)
- [ ] Implement `IInputHandler` (event translation)
- [ ] Implement `IUiRenderer` (template mapping)
- [ ] Implement `ICapabilityProvider` (capability declaration)
- [ ] Create `PlatformAdapterBase` subclass
- [ ] Register with `REGISTER_ADAPTER`
- [ ] Add CMake build rules
- [ ] Write unit tests
- [ ] Write integration tests
- [ ] Document platform-specific behaviors
- [ ] Add example vehicle profile
- [ ] Test with real hardware/emulator

## Common Patterns

### Async Operations

Use the event router for async completion:

```cpp
// In connection manager
void on_protocol_handshake_complete() {
    set_state(State::Connected);
    // Notify middleware
    if (data_callback_) {
        std::vector<uint8_t> connected_msg = {0x01, 0x00}; // Connected
        notify_data_received(connected_msg);
    }
}
```

### Error Handling

```cpp
Result<void> MyConnectionManager::connect(const VehicleProfile& profile) {
    if (!transport_->open()) {
        set_state(State::Error, core::ErrorCode::ConnectionFailed);
        return Result<void>(core::make_error_code(core::ErrorCode::ConnectionFailed));
    }
    // ...
}
```

### Resource Cleanup

Always implement RAII:

```cpp
MyConnectionManager::~MyConnectionManager() {
    if (state_.load() != State::Disconnected) {
        disconnect();  // Best effort
    }
}
```

## Conclusion

The middleware's adapter pattern allows adding new projection platforms without modifying core logic. Each adapter encapsulates platform-specific complexity behind well-defined interfaces, enabling:

1. **Isolation**: Platform bugs don't affect core
2. **Testability**: Adapters can be mocked/stubbed
3. **Maintainability**: Clear separation of concerns
4. **Extensibility**: New platforms = new adapter only
5. **Configuration**: Vehicle profiles drive capability negotiation

For questions or contributions, see the project documentation plz.

---


### Transport Selection Simulation
```cpp
// CLI option: --transport usb|bluetooth
// Default: usb
// Only affects Android Auto adapter; IVI/Smart Cluster have their own transports
```

### AOA Handshake Visualization
During `start session` for Android Auto with USB transport:
```
[Session] State: Discovering -> Connecting (transport=USB)
[USB] GET_PROTOCOL request sent (VID=0x18D1, PID=0x2D00)
[USB] SEND_STRING: manufacturer="Generic", model="IVI System", version="1.0"
[USB] START_ACCESSORY
[USB] Bulk endpoints opened
[Session] State: Connecting -> Connected (negotiated caps...)
```

### Capability Comparison in Status
The `status` command shows side-by-side Vehicle Profile vs Negotiated capabilities:
```
[info] === CAPABILITIES ===
[info] Vehicle Profile:        Negotiated (Phone):
[info]   max_video: 1920x1080     max_video: 1280x720
[info]   codecs: H264,VP8,VP9     codecs: H264,VP8
[info]   templates: 9 types       templates: 7 types
[info]   audio: yes               audio: yes
[info]   nav: yes                 nav: yes
```

### Message Queue Metrics (Simulation)
Atomic counters track simulated message flow:
```cpp
std::atomic<uint64_t> messages_sent_{0};
std::atomic<uint64_t> messages_received_{0};
std::atomic<uint64_t> bytes_sent_{0};
std::atomic<uint64_t> bytes_received_{0};
```
Displayed in `status`:
```
[info] === MESSAGE QUEUE ===
[info]   sent=12 recv=8 bytes_sent=4KB bytes_recv=1KB
[info]   Queue Depth: send=0/100 recv=0/100 (flow control: OK)
```

### Config-Driven Parameters
Reads from `config_example.json` platform_configs:
```json
"platform_configs": {
  "android_auto": {
    "video_bitrate_kbps": "8000",
    "audio_sample_rate": "48000",
    "max_reconnect_attempts": "3",
    "reconnect_delay_ms": "2000",
    "enable_wireless": "true"
  }
}
```
Used in:
- `render video`: logs `video_bitrate_kbps`
- `render audio`: logs `audio_sample_rate`
- `simulate reconnection`: uses `max_reconnect_attempts` and `reconnect_delay_ms`

### Reconnection Demo with Exponential Backoff
New command: `simulate reconnection`
```
pp> simulate reconnection
[event] Reconnection attempt 1/3 (delay: 2000ms)
[event] Reconnection attempt 2/3 (delay: 4000ms)
[event] Reconnection attempt 3/3 (delay: 8000ms)
[event] Reconnection successful - session restored
```

### Protocol Message Display
Simulated protocol messages shown during operations:
- AOA control: `GET_PROTOCOL`, `SEND_STRING`, `START_ACCESSORY`
- Data channel: `VIDEO_FRAME`, `AUDIO_FRAME`, `CONTROL_CMD`, `INPUT_EVENT`


