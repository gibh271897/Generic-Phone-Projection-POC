<?xml version='1.0' encoding='UTF-8' standalone='yes' ?>
<tagfile doxygen_version="1.18.0" doxygen_gitid="8e760943e5d9581a444cf327f43a0b4d20d29482">
  <compound kind="file">
    <name>android_auto_adapter.hpp</name>
    <path>include/android_auto/</path>
    <filename>android__auto__adapter_8hpp.html</filename>
    <includes id="platform__adapter_8hpp" name="platform_adapter.hpp" local="yes" import="no" module="no" objc="no">platform/platform_adapter.hpp</includes>
    <includes id="connection__manager_8hpp" name="connection_manager.hpp" local="yes" import="no" module="no" objc="no">platform/connection_manager.hpp</includes>
    <includes id="resource__manager_8hpp" name="resource_manager.hpp" local="yes" import="no" module="no" objc="no">platform/resource_manager.hpp</includes>
    <includes id="input__handler_8hpp" name="input_handler.hpp" local="yes" import="no" module="no" objc="no">platform/input_handler.hpp</includes>
    <includes id="ui__renderer_8hpp" name="ui_renderer.hpp" local="yes" import="no" module="no" objc="no">platform/ui_renderer.hpp</includes>
    <includes id="capability__provider_8hpp" name="capability_provider.hpp" local="yes" import="no" module="no" objc="no">platform/capability_provider.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::android_auto::AndroidAutoAdapter</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoCapabilityProvider</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoConnectionManager</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoInputHandler</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoResourceManager</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoUiRenderer</class>
    <class kind="class">phone_projection::android_auto::Result</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::android_auto</namespace>
    <member kind="variable" static="yes">
      <type>static phone_projection::platform::AdapterRegistrar&lt; phone_projection::android_auto::AndroidAutoAdapter &gt;</type>
      <name>adapter_registrar_android_auto</name>
      <anchorfile>android__auto__adapter_8hpp.html</anchorfile>
      <anchor>a978bd8b70ac368f90af9214245b3b0fc</anchor>
      <arglist>(&quot;android_auto&quot;)</arglist>
    </member>
  </compound>
  <compound kind="file">
    <name>carplay_adapter.hpp</name>
    <path>include/carplay/</path>
    <filename>carplay__adapter_8hpp.html</filename>
    <includes id="platform__adapter_8hpp" name="platform_adapter.hpp" local="yes" import="no" module="no" objc="no">platform/platform_adapter.hpp</includes>
    <includes id="connection__manager_8hpp" name="connection_manager.hpp" local="yes" import="no" module="no" objc="no">platform/connection_manager.hpp</includes>
    <includes id="resource__manager_8hpp" name="resource_manager.hpp" local="yes" import="no" module="no" objc="no">platform/resource_manager.hpp</includes>
    <includes id="input__handler_8hpp" name="input_handler.hpp" local="yes" import="no" module="no" objc="no">platform/input_handler.hpp</includes>
    <includes id="ui__renderer_8hpp" name="ui_renderer.hpp" local="yes" import="no" module="no" objc="no">platform/ui_renderer.hpp</includes>
    <includes id="capability__provider_8hpp" name="capability_provider.hpp" local="yes" import="no" module="no" objc="no">platform/capability_provider.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::carplay::CarPlayAdapter</class>
    <class kind="class">phone_projection::carplay::CarPlayCapabilityProvider</class>
    <class kind="class">phone_projection::carplay::CarPlayConnectionManager</class>
    <class kind="class">phone_projection::carplay::CarPlayInputHandler</class>
    <class kind="class">phone_projection::carplay::CarPlayResourceManager</class>
    <class kind="class">phone_projection::carplay::CarPlayUiRenderer</class>
    <class kind="class">phone_projection::carplay::Result</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::carplay</namespace>
    <member kind="variable" static="yes">
      <type>static phone_projection::platform::AdapterRegistrar&lt; phone_projection::carplay::CarPlayAdapter &gt;</type>
      <name>adapter_registrar_carplay</name>
      <anchorfile>carplay__adapter_8hpp.html</anchorfile>
      <anchor>a23ad9ce8e3a0c47706793433f5d805a1</anchor>
      <arglist>(&quot;carplay&quot;)</arglist>
    </member>
  </compound>
  <compound kind="file">
    <name>common.hpp</name>
    <path>include/common/</path>
    <filename>common_8hpp.html</filename>
    <class kind="class">phone_projection::common::ConcurrentQueue</class>
    <class kind="class">phone_projection::common::JsonConfig</class>
    <class kind="class">phone_projection::common::Logger</class>
    <class kind="class">phone_projection::common::ScopedTimer</class>
    <class kind="class">phone_projection::common::ThreadPool</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::common</namespace>
    <member kind="define">
      <type>#define</type>
      <name>PP_LOG_CRITICAL</name>
      <anchorfile>common_8hpp.html</anchorfile>
      <anchor>a24f42247152ba8b15778fa4b68f2f122</anchor>
      <arglist>(...)</arglist>
    </member>
    <member kind="define">
      <type>#define</type>
      <name>PP_LOG_DEBUG</name>
      <anchorfile>common_8hpp.html</anchorfile>
      <anchor>a4aeda53ec203e147dcf591f7089176e5</anchor>
      <arglist>(...)</arglist>
    </member>
    <member kind="define">
      <type>#define</type>
      <name>PP_LOG_ERROR</name>
      <anchorfile>common_8hpp.html</anchorfile>
      <anchor>a5c7d3f4d03a5b311723460b20c979f72</anchor>
      <arglist>(...)</arglist>
    </member>
    <member kind="define">
      <type>#define</type>
      <name>PP_LOG_INFO</name>
      <anchorfile>common_8hpp.html</anchorfile>
      <anchor>a32c7770d8fafc439a2d1b0ee5379b694</anchor>
      <arglist>(...)</arglist>
    </member>
    <member kind="define">
      <type>#define</type>
      <name>PP_LOG_TRACE</name>
      <anchorfile>common_8hpp.html</anchorfile>
      <anchor>a8803d37429fe61241480799da0991f16</anchor>
      <arglist>(...)</arglist>
    </member>
    <member kind="define">
      <type>#define</type>
      <name>PP_LOG_WARN</name>
      <anchorfile>common_8hpp.html</anchorfile>
      <anchor>a4fd9f5ed95c2960a5cb06e5fedb2c8bf</anchor>
      <arglist>(...)</arglist>
    </member>
  </compound>
  <compound kind="file">
    <name>auth_manager.hpp</name>
    <path>include/core/</path>
    <filename>auth__manager_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="struct">phone_projection::core::AuthCredentials</class>
    <class kind="struct">phone_projection::core::AuthEvent</class>
    <class kind="struct">phone_projection::core::AuthResult</class>
    <class kind="class">phone_projection::core::IAuthenticationManager</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>interfaces.hpp</name>
    <path>include/core/</path>
    <filename>interfaces_8hpp.html</filename>
    <class kind="struct">phone_projection::core::Capabilities</class>
    <class kind="struct">phone_projection::core::Event</class>
    <class kind="class">phone_projection::core::ICapabilityProvider</class>
    <class kind="class">phone_projection::core::IConfigurationManager</class>
    <class kind="class">phone_projection::core::IConnectionManager</class>
    <class kind="class">phone_projection::core::IErrorHandler</class>
    <class kind="class">phone_projection::core::IEventRouter</class>
    <class kind="class">phone_projection::core::IInputHandler</class>
    <class kind="class">phone_projection::core::ILifecycleManager</class>
    <class kind="class">phone_projection::core::IPlatformAdapter</class>
    <class kind="struct">phone_projection::core::IPlatformAdapter::Metadata</class>
    <class kind="class">phone_projection::core::IProjectionMiddleware</class>
    <class kind="class">phone_projection::core::IResourceManager</class>
    <class kind="struct">phone_projection::core::IResourceManager::ResourceGrant</class>
    <class kind="class">phone_projection::core::ISessionManager</class>
    <class kind="class">phone_projection::core::IUiRenderer</class>
    <class kind="struct">phone_projection::core::KeyEvent</class>
    <class kind="class">phone_projection::core::Result</class>
    <class kind="class">phone_projection::core::Result&lt; void &gt;</class>
    <class kind="struct">phone_projection::core::RotaryEvent</class>
    <class kind="struct">phone_projection::core::TouchEvent</class>
    <class kind="struct">phone_projection::core::VehicleProfile</class>
    <class kind="struct">phone_projection::core::VoiceEvent</class>
    <class kind="struct">std::is_error_code_enum&lt; phone_projection::core::ErrorCode &gt;</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
    <namespace>std</namespace>
  </compound>
  <compound kind="file">
    <name>logging_diagnostics.hpp</name>
    <path>include/core/</path>
    <filename>logging__diagnostics_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="struct">phone_projection::core::DiagnosticEvent</class>
    <class kind="class">phone_projection::core::ILoggingDiagnosticsManager</class>
    <class kind="class">phone_projection::core::ITimedOperation</class>
    <class kind="struct">phone_projection::core::LogEntry</class>
    <class kind="struct">phone_projection::core::LogRotationConfig</class>
    <class kind="struct">phone_projection::core::PerformanceMetrics</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>ivi_adapter.hpp</name>
    <path>include/ivi/</path>
    <filename>ivi__adapter_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="platform__adapter_8hpp" name="platform_adapter.hpp" local="yes" import="no" module="no" objc="no">platform/platform_adapter.hpp</includes>
    <class kind="class">phone_projection::ivi::IVIAdapter</class>
    <class kind="class">phone_projection::ivi::IVICapabilityProvider</class>
    <class kind="class">phone_projection::ivi::IVIConnectionManager</class>
    <class kind="class">phone_projection::ivi::IVIInputHandler</class>
    <class kind="class">phone_projection::ivi::IVIResourceManager</class>
    <class kind="struct">phone_projection::ivi::IVIResourceManager::ResourceInfo</class>
    <class kind="struct">phone_projection::ivi::IVIResourceManager::ZoneResources</class>
    <class kind="class">phone_projection::ivi::IVIUiRenderer</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::ivi</namespace>
    <member kind="variable" static="yes">
      <type>static phone_projection::platform::AdapterRegistrar&lt; phone_projection::ivi::IVIAdapter &gt;</type>
      <name>adapter_registrar_ivi</name>
      <anchorfile>ivi__adapter_8hpp.html</anchorfile>
      <anchor>a192f7e3c26947e78c225cc36fcbc7950</anchor>
      <arglist>(&quot;ivi&quot;)</arglist>
    </member>
  </compound>
  <compound kind="file">
    <name>capability_provider.hpp</name>
    <path>include/platform/</path>
    <filename>capability__provider_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="class">phone_projection::platform::CapabilityProviderBase</class>
    <class kind="class">phone_projection::platform::Result</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>connection_manager.hpp</name>
    <path>include/platform/</path>
    <filename>connection__manager_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="class">phone_projection::platform::ConnectionManagerBase</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>input_handler.hpp</name>
    <path>include/platform/</path>
    <filename>input__handler_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="class">phone_projection::platform::InputHandlerBase</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>platform_adapter.hpp</name>
    <path>include/platform/</path>
    <filename>platform__adapter_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="class">phone_projection::platform::AdapterFactory</class>
    <class kind="class">phone_projection::platform::AdapterRegistrar</class>
    <class kind="class">phone_projection::platform::PlatformAdapterBase</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
    <member kind="define">
      <type>#define</type>
      <name>REGISTER_ADAPTER</name>
      <anchorfile>platform__adapter_8hpp.html</anchorfile>
      <anchor>ac0aa874f4225aded2f5b214d25828675</anchor>
      <arglist>(AdapterType, name)</arglist>
    </member>
  </compound>
  <compound kind="file">
    <name>resource_manager.hpp</name>
    <path>include/platform/</path>
    <filename>resource__manager_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="class">phone_projection::platform::ResourceManagerBase</class>
    <class kind="struct">phone_projection::platform::ResourceManagerBase::ResourceState</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>ui_renderer.hpp</name>
    <path>include/platform/</path>
    <filename>ui__renderer_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <class kind="class">phone_projection::platform::UiRendererBase</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>smart_cluster_adapter.hpp</name>
    <path>include/smart_cluster/</path>
    <filename>smart__cluster__adapter_8hpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="platform__adapter_8hpp" name="platform_adapter.hpp" local="yes" import="no" module="no" objc="no">platform/platform_adapter.hpp</includes>
    <class kind="class">phone_projection::smart_cluster::SmartClusterAdapter</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterCapabilityProvider</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterConnectionManager</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterInputHandler</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterResourceManager</class>
    <class kind="struct">phone_projection::smart_cluster::SmartClusterResourceManager::ResourceInfo</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterUiRenderer</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::smart_cluster</namespace>
    <member kind="variable" static="yes">
      <type>static phone_projection::platform::AdapterRegistrar&lt; phone_projection::smart_cluster::SmartClusterAdapter &gt;</type>
      <name>adapter_registrar_smart_cluster</name>
      <anchorfile>smart__cluster__adapter_8hpp.html</anchorfile>
      <anchor>a9e78e48b876bc9a3b1811fe6c17f4346</anchor>
      <arglist>(&quot;smart_cluster&quot;)</arglist>
    </member>
  </compound>
  <compound kind="file">
    <name>android_auto_adapter.cpp</name>
    <path>src/android_auto/</path>
    <filename>android__auto__adapter_8cpp.html</filename>
    <includes id="android__auto__adapter_8hpp" name="android_auto_adapter.hpp" local="yes" import="no" module="no" objc="no">android_auto/android_auto_adapter.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::android_auto</namespace>
  </compound>
  <compound kind="file">
    <name>carplay_adapter.cpp</name>
    <path>src/carplay/</path>
    <filename>carplay__adapter_8cpp.html</filename>
    <includes id="carplay__adapter_8hpp" name="carplay_adapter.hpp" local="yes" import="no" module="no" objc="no">carplay/carplay_adapter.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::carplay</namespace>
  </compound>
  <compound kind="file">
    <name>common.cpp</name>
    <path>src/common/</path>
    <filename>common_8cpp.html</filename>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::common</namespace>
  </compound>
  <compound kind="file">
    <name>auth_manager.cpp</name>
    <path>src/core/</path>
    <filename>auth__manager_8cpp.html</filename>
    <includes id="auth__manager_8hpp" name="auth_manager.hpp" local="yes" import="no" module="no" objc="no">core/auth_manager.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::core::AuthenticationManagerImpl</class>
    <class kind="struct">phone_projection::core::AuthenticationManagerImpl::AuthInfo</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>config_manager.cpp</name>
    <path>src/core/</path>
    <filename>config__manager_8cpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::core::ConfigManagerImpl</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>error_handler.cpp</name>
    <path>src/core/</path>
    <filename>error__handler_8cpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::core::ErrorHandlerImpl</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>event_router.cpp</name>
    <path>src/core/</path>
    <filename>event__router_8cpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::core::EventRouterImpl</class>
    <class kind="struct">phone_projection::core::SubscriptionEntry</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>lifecycle_manager.cpp</name>
    <path>src/core/</path>
    <filename>lifecycle__manager_8cpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <includes id="platform__adapter_8hpp" name="platform_adapter.hpp" local="yes" import="no" module="no" objc="no">platform/platform_adapter.hpp</includes>
    <includes id="android__auto__adapter_8hpp" name="android_auto_adapter.hpp" local="yes" import="no" module="no" objc="no">android_auto/android_auto_adapter.hpp</includes>
    <includes id="ivi__adapter_8hpp" name="ivi_adapter.hpp" local="yes" import="no" module="no" objc="no">ivi/ivi_adapter.hpp</includes>
    <includes id="carplay__adapter_8hpp" name="carplay_adapter.hpp" local="yes" import="no" module="no" objc="no">carplay/carplay_adapter.hpp</includes>
    <includes id="smart__cluster__adapter_8hpp" name="smart_cluster_adapter.hpp" local="yes" import="no" module="no" objc="no">smart_cluster/smart_cluster_adapter.hpp</includes>
    <class kind="class">phone_projection::core::LifecycleManagerImpl</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>logging_diagnostics.cpp</name>
    <path>src/core/</path>
    <filename>logging__diagnostics_8cpp.html</filename>
    <includes id="logging__diagnostics_8hpp" name="logging_diagnostics.hpp" local="yes" import="no" module="no" objc="no">core/logging_diagnostics.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <class kind="class">phone_projection::core::LoggingDiagnosticsManagerImpl</class>
    <class kind="struct">phone_projection::core::LoggingDiagnosticsManagerImpl::LogQueueItem</class>
    <class kind="class">phone_projection::core::TimedOperationImpl</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>projection_middleware.cpp</name>
    <path>src/core/</path>
    <filename>projection__middleware_8cpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="auth__manager_8hpp" name="auth_manager.hpp" local="yes" import="no" module="no" objc="no">core/auth_manager.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <includes id="ivi__adapter_8hpp" name="ivi_adapter.hpp" local="yes" import="no" module="no" objc="no">ivi/ivi_adapter.hpp</includes>
    <includes id="smart__cluster__adapter_8hpp" name="smart_cluster_adapter.hpp" local="yes" import="no" module="no" objc="no">smart_cluster/smart_cluster_adapter.hpp</includes>
    <includes id="android__auto__adapter_8hpp" name="android_auto_adapter.hpp" local="yes" import="no" module="no" objc="no">android_auto/android_auto_adapter.hpp</includes>
    <includes id="carplay__adapter_8hpp" name="carplay_adapter.hpp" local="yes" import="no" module="no" objc="no">carplay/carplay_adapter.hpp</includes>
    <class kind="class">phone_projection::core::ProjectionMiddlewareImpl</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>session_manager.cpp</name>
    <path>src/core/</path>
    <filename>session__manager_8cpp.html</filename>
    <includes id="interfaces_8hpp" name="interfaces.hpp" local="yes" import="no" module="no" objc="no">core/interfaces.hpp</includes>
    <includes id="auth__manager_8hpp" name="auth_manager.hpp" local="yes" import="no" module="no" objc="no">core/auth_manager.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <includes id="connection__manager_8hpp" name="connection_manager.hpp" local="yes" import="no" module="no" objc="no">platform/connection_manager.hpp</includes>
    <class kind="class">phone_projection::core::SessionManagerImpl</class>
    <class kind="struct">phone_projection::core::SessionManagerImpl::SessionInfo</class>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::core</namespace>
  </compound>
  <compound kind="file">
    <name>ivi_adapter.cpp</name>
    <path>src/ivi/</path>
    <filename>ivi__adapter_8cpp.html</filename>
    <includes id="ivi__adapter_8hpp" name="ivi_adapter.hpp" local="yes" import="no" module="no" objc="no">ivi/ivi_adapter.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::ivi</namespace>
  </compound>
  <compound kind="file">
    <name>capability_provider.cpp</name>
    <path>src/platform/</path>
    <filename>capability__provider_8cpp.html</filename>
    <includes id="capability__provider_8hpp" name="capability_provider.hpp" local="yes" import="no" module="no" objc="no">platform/capability_provider.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>connection_manager.cpp</name>
    <path>src/platform/</path>
    <filename>connection__manager_8cpp.html</filename>
    <includes id="connection__manager_8hpp" name="connection_manager.hpp" local="yes" import="no" module="no" objc="no">platform/connection_manager.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>input_handler.cpp</name>
    <path>src/platform/</path>
    <filename>input__handler_8cpp.html</filename>
    <includes id="input__handler_8hpp" name="input_handler.hpp" local="yes" import="no" module="no" objc="no">platform/input_handler.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>platform_adapter.cpp</name>
    <path>src/platform/</path>
    <filename>platform__adapter_8cpp.html</filename>
    <includes id="platform__adapter_8hpp" name="platform_adapter.hpp" local="yes" import="no" module="no" objc="no">platform/platform_adapter.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>resource_manager.cpp</name>
    <path>src/platform/</path>
    <filename>resource__manager_8cpp.html</filename>
    <includes id="resource__manager_8hpp" name="resource_manager.hpp" local="yes" import="no" module="no" objc="no">platform/resource_manager.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>ui_renderer.cpp</name>
    <path>src/platform/</path>
    <filename>ui__renderer_8cpp.html</filename>
    <includes id="ui__renderer_8hpp" name="ui_renderer.hpp" local="yes" import="no" module="no" objc="no">platform/ui_renderer.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::platform</namespace>
  </compound>
  <compound kind="file">
    <name>smart_cluster_adapter.cpp</name>
    <path>src/smart_cluster/</path>
    <filename>smart__cluster__adapter_8cpp.html</filename>
    <includes id="smart__cluster__adapter_8hpp" name="smart_cluster_adapter.hpp" local="yes" import="no" module="no" objc="no">smart_cluster/smart_cluster_adapter.hpp</includes>
    <includes id="common_8hpp" name="common.hpp" local="yes" import="no" module="no" objc="no">common/common.hpp</includes>
    <namespace>phone_projection</namespace>
    <namespace>phone_projection::smart_cluster</namespace>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::AndroidAutoAdapter</name>
    <filename>classphone__projection_1_1android__auto_1_1AndroidAutoAdapter.html</filename>
    <base>phone_projection::platform::PlatformAdapterBase</base>
    <member kind="function">
      <type></type>
      <name>AndroidAutoAdapter</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoAdapter.html</anchorfile>
      <anchor>a5ab7c56c3868521adb7b166d69ac56a9</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AndroidAutoAdapter</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoAdapter.html</anchorfile>
      <anchor>a098d3a8f116077fa4816fb98eb7f798a</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoAdapter.html</anchorfile>
      <anchor>afb38209f178ca85c3d72fae1edcd8ab7</anchor>
      <arglist>(const std::string &amp;config) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoAdapter.html</anchorfile>
      <anchor>a40dbc235d9bac2360c8a9a16ddc40dc1</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::Capabilities</type>
      <name>capabilities_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoAdapter.html</anchorfile>
      <anchor>a3fffb6c7854d73d7e590cbcfc9cecf05</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::AndroidAutoCapabilityProvider</name>
    <filename>classphone__projection_1_1android__auto_1_1AndroidAutoCapabilityProvider.html</filename>
    <base>phone_projection::platform::CapabilityProviderBase</base>
    <member kind="function">
      <type></type>
      <name>AndroidAutoCapabilityProvider</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoCapabilityProvider.html</anchorfile>
      <anchor>af3e336557a749ae7690e16044969c9b4</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AndroidAutoCapabilityProvider</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoCapabilityProvider.html</anchorfile>
      <anchor>a464c74e86cc5eef9db9de345b128b73a</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>const core::Capabilities &amp;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoCapabilityProvider.html</anchorfile>
      <anchor>a3f2b4af0983c8403a4649a28e880c45a</anchor>
      <arglist>() const override</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::AndroidAutoConnectionManager</name>
    <filename>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</filename>
    <base>phone_projection::platform::ConnectionManagerBase</base>
    <member kind="function">
      <type></type>
      <name>AndroidAutoConnectionManager</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>aff51c0e900d0313257af5d1bb9983767</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AndroidAutoConnectionManager</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a5ab30377e08f3e50d4637ee81b7b335d</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a7b92b42439bff73f464a52eca8cf00a5</anchor>
      <arglist>(const core::VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a5b0e6e0cea0b60fb6a4efb79ec170f1c</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>send_data</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>aadec11743a5597fba37ce12f4f682d5c</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_failure</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a514b4d0cf6374b33449bfa60445c134c</anchor>
      <arglist>(core::ErrorCode error)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_link_loss</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>adc2c81b66b1339622a27d10ae50f2ad6</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>run_connection_simulation</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>aa9cad372bec6032aeb02877835b8f7ad</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::VehicleProfile</type>
      <name>current_profile_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a42546b205bc5ba142102f1d01dcc4aac</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::condition_variable</type>
      <name>simulation_cv_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a85955482ae3845a8c4031ee06f8f01cc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>simulation_mutex_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>a5526386478f6ca0dd98bf587b88f19c7</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::thread</type>
      <name>simulation_thread_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>ab8635f3cea435ca0f9ba6561893fb624</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>stop_simulation_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoConnectionManager.html</anchorfile>
      <anchor>af9cc8417e344c4dd426d94bb91b7553a</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::AndroidAutoInputHandler</name>
    <filename>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</filename>
    <base>phone_projection::platform::InputHandlerBase</base>
    <member kind="function">
      <type></type>
      <name>AndroidAutoInputHandler</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>ab52045f933703da47d191b2fe6f65e30</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AndroidAutoInputHandler</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>a8104537677530a635085b0a4ea5cdbab</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>send_input</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>a44c26566b0d24bc564e3e2ec9b327b70</anchor>
      <arglist>(const core::Event &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>set_focus</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>af12005f77fa7f48c15876e85d16e1096</anchor>
      <arglist>(bool focused) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_key</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>a6411897ecaac0a11ca1b758f583f1b60</anchor>
      <arglist>(uint32_t key_code, core::KeyEvent::Action action, const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_rotary</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>a4513ac34ab84d1d815e6bf9fb931d275</anchor>
      <arglist>(core::RotaryEvent::Action action, int32_t steps, const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_touch</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>ad449193763dc1787c5f14e9b96618d8d</anchor>
      <arglist>(float x, float y, core::TouchEvent::Action action, const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_voice</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoInputHandler.html</anchorfile>
      <anchor>a3dd5ea8c5ef489f311305ae1b7920726</anchor>
      <arglist>(const std::string &amp;transcript, float confidence, bool is_final, const std::string &amp;session_id)</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::AndroidAutoResourceManager</name>
    <filename>classphone__projection_1_1android__auto_1_1AndroidAutoResourceManager.html</filename>
    <base>phone_projection::platform::ResourceManagerBase</base>
    <member kind="function">
      <type></type>
      <name>AndroidAutoResourceManager</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoResourceManager.html</anchorfile>
      <anchor>aa86a1c242fc5b216202fc09d5594d7a4</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AndroidAutoResourceManager</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoResourceManager.html</anchorfile>
      <anchor>aebe9f9032a0d53acf994937827867f91</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoResourceManager.html</anchorfile>
      <anchor>a79296c10a0896fe85cb42b8c7b87dacd</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id) override</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::AndroidAutoUiRenderer</name>
    <filename>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</filename>
    <base>phone_projection::platform::UiRendererBase</base>
    <member kind="function">
      <type></type>
      <name>AndroidAutoUiRenderer</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a243e6186826ec3acdaf22ceaf874fe3d</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AndroidAutoUiRenderer</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a0a2c03d2fbc4d143641e44a1142118ca</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>const std::string &amp;</type>
      <name>get_last_template_payload</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a40ebd81855459f52d74f8a3671a88fdf</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>TemplateType</type>
      <name>get_last_template_type</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a44b44a9f6dbeddd6dfdeb4193707df8c</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>invalidate</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a56700be553d5646806685ce74b9bceed</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a793e9da2f3d076f0f3028398aafd676d</anchor>
      <arglist>(TemplateType type, const std::string &amp;json_payload) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>last_template_payload_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a74b1337cc292877b9e89a7dba5814487</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TemplateType</type>
      <name>last_template_type_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1AndroidAutoUiRenderer.html</anchorfile>
      <anchor>a0e55162279f546771fba328b422ebdbd</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::android_auto::Result</name>
    <filename>classphone__projection_1_1android__auto_1_1Result.html</filename>
    <templarg>typename T</templarg>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const T &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(T &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>const T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>T</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::CarPlayAdapter</name>
    <filename>classphone__projection_1_1carplay_1_1CarPlayAdapter.html</filename>
    <base>phone_projection::platform::PlatformAdapterBase</base>
    <member kind="function">
      <type></type>
      <name>CarPlayAdapter</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayAdapter.html</anchorfile>
      <anchor>adcc6c76fc0f2f3f26d1cf30580788f99</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~CarPlayAdapter</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayAdapter.html</anchorfile>
      <anchor>a5adacde10b806d3a9a675ec2d61f20e0</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayAdapter.html</anchorfile>
      <anchor>a0d13a40e25cdfe8692cae0dd7f4d2404</anchor>
      <arglist>(const std::string &amp;config) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayAdapter.html</anchorfile>
      <anchor>a8df6e2dc6bf96ac7514bfdf4f1d30894</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::Capabilities</type>
      <name>capabilities_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayAdapter.html</anchorfile>
      <anchor>a6b15b2278a314027095a4c980984fe8b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::CarPlayCapabilityProvider</name>
    <filename>classphone__projection_1_1carplay_1_1CarPlayCapabilityProvider.html</filename>
    <base>phone_projection::platform::CapabilityProviderBase</base>
    <member kind="function">
      <type></type>
      <name>CarPlayCapabilityProvider</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayCapabilityProvider.html</anchorfile>
      <anchor>a21444711135519bfc48d4dcfe04fe911</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~CarPlayCapabilityProvider</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayCapabilityProvider.html</anchorfile>
      <anchor>a627abc71e613dcf79712f284af0113af</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>const core::Capabilities &amp;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayCapabilityProvider.html</anchorfile>
      <anchor>a596de1f145776d273732ea3762526e5c</anchor>
      <arglist>() const override</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::CarPlayConnectionManager</name>
    <filename>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</filename>
    <base>phone_projection::platform::ConnectionManagerBase</base>
    <member kind="function">
      <type></type>
      <name>CarPlayConnectionManager</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a875a6f10dd4138704d2d7ddb55a462e1</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~CarPlayConnectionManager</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a14a1b255d0ec3fc8c3dffd8c3e8318f7</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a2492bf96fd88196e3aa96907487c54a5</anchor>
      <arglist>(const core::VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a08d1b52cda7100d2fc7e468f280ab299</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>send_data</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a6c6d2f408b48a785d500f6db96f6d869</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_failure</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>af93c036ad03a17e775b4457d7c9fafda</anchor>
      <arglist>(core::ErrorCode error)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_link_loss</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a5bdbc526db6b5d9fa4bdad8635c529cc</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>run_connection_simulation</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a6acdc5acbd27c18920f25ee79d321e3a</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::VehicleProfile</type>
      <name>current_profile_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a2a3b7af8e7fe762d37eaf699bde332e5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::condition_variable</type>
      <name>simulation_cv_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a7a4c03256189d0772126d2cb1808450d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>simulation_mutex_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>afd50c9d9093c221a4b99b58782765d3e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::thread</type>
      <name>simulation_thread_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>add5b730bdcd19e316b4e8714d4b3c7f8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>stop_simulation_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayConnectionManager.html</anchorfile>
      <anchor>a3f422136a597011fa7c8d0c6ce8c3d85</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::CarPlayInputHandler</name>
    <filename>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</filename>
    <base>phone_projection::platform::InputHandlerBase</base>
    <member kind="function">
      <type></type>
      <name>CarPlayInputHandler</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>a7712e962cf2764653a817400fcd08000</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~CarPlayInputHandler</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>a87e12f1f86ffcdc6f63db5c31e1281e9</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>send_input</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>adc8fe57bb227b1b3d202772391cf5bbc</anchor>
      <arglist>(const core::Event &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>set_focus</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>a71a7573d64963b3274f8cd19ab5fe8da</anchor>
      <arglist>(bool focused) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_key</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>a2544c01401deadd3c80be7e4cc64d9d3</anchor>
      <arglist>(uint32_t key_code, core::KeyEvent::Action action, const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_rotary</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>aab6fa64a050ac9b478e4684391a07fb5</anchor>
      <arglist>(core::RotaryEvent::Action action, int32_t steps, const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_siri</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>a51dc8bbb46fd1f8e2958be74f1e8a555</anchor>
      <arglist>(const std::string &amp;transcript, float confidence, bool is_final, const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_touch</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayInputHandler.html</anchorfile>
      <anchor>a750b5a14bdf47f9aece182bc05271860</anchor>
      <arglist>(float x, float y, core::TouchEvent::Action action, const std::string &amp;session_id)</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::CarPlayResourceManager</name>
    <filename>classphone__projection_1_1carplay_1_1CarPlayResourceManager.html</filename>
    <base>phone_projection::platform::ResourceManagerBase</base>
    <member kind="function">
      <type></type>
      <name>CarPlayResourceManager</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayResourceManager.html</anchorfile>
      <anchor>ab473d0e57d2405c15c6c9f386c136d42</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~CarPlayResourceManager</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayResourceManager.html</anchorfile>
      <anchor>a922764863fa9ed3ec09207bca7d7679d</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayResourceManager.html</anchorfile>
      <anchor>ae8d09a4c129474c883a42b99d8eae1c1</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id) override</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::CarPlayUiRenderer</name>
    <filename>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</filename>
    <base>phone_projection::platform::UiRendererBase</base>
    <member kind="function">
      <type></type>
      <name>CarPlayUiRenderer</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>a69227ca9a1053a0d0d05173604b3c0ff</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~CarPlayUiRenderer</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>a31385c988c378873e88282a39935175c</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>const std::string &amp;</type>
      <name>get_last_template_payload</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>a4683c6b5f7ee3caadcb5691573392041</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>TemplateType</type>
      <name>get_last_template_type</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>a5a138b66c9e9f6e154a554b1cce60f82</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>invalidate</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>a44673615797f24877c2b6ca570b55bb5</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>adaf32e134ee018b3912ca8a22c198497</anchor>
      <arglist>(TemplateType type, const std::string &amp;json_payload) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>last_template_payload_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>a69ceb62e159dff036402a33af2bfc104</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TemplateType</type>
      <name>last_template_type_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1CarPlayUiRenderer.html</anchorfile>
      <anchor>ae812c5f86cdea4234d46f3bfc8619be7</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::carplay::Result</name>
    <filename>classphone__projection_1_1carplay_1_1Result.html</filename>
    <templarg>typename T</templarg>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const T &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(T &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>const T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>T</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::common::ConcurrentQueue</name>
    <filename>classphone__projection_1_1common_1_1ConcurrentQueue.html</filename>
    <templarg>typename T</templarg>
    <member kind="function">
      <type>bool</type>
      <name>empty</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>af4c0185faaaa2efd2e149dfe8310644b</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>push</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>aa79d8f677834b228565a8c919f392e32</anchor>
      <arglist>(T &amp;&amp;item)</arglist>
    </member>
    <member kind="function">
      <type>size_t</type>
      <name>size</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>acd418e9909f0028589ebb25e621d3ccc</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>try_pop</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>a2135c26ebcb5e1d681459775ea869556</anchor>
      <arglist>(T &amp;item)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>wait_pop</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>aba6c15c3ca6e911aafe2e7ae4b7c79ec</anchor>
      <arglist>(T &amp;item)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::condition_variable</type>
      <name>cv_</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>a0e62da88d3aa025011e73bb67335ca52</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>ad02c20dac01330dc9b042fb47ed6dd43</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::queue&lt; T &gt;</type>
      <name>queue_</name>
      <anchorfile>classphone__projection_1_1common_1_1ConcurrentQueue.html</anchorfile>
      <anchor>a4e6ed7e05aac6c7e63a13bf6a508f585</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::common::JsonConfig</name>
    <filename>classphone__projection_1_1common_1_1JsonConfig.html</filename>
    <member kind="function">
      <type></type>
      <name>JsonConfig</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a69943c6f9a44e57609447cfa3cb8aef4</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>JsonConfig</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a5724bc10316d3420566ea649fac4fe64</anchor>
      <arglist>(const std::filesystem::path &amp;file_path)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>JsonConfig</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a705899da93b12f46cfeaee68c2483846</anchor>
      <arglist>(const std::string &amp;json_string)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>clear</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a9304a03699205671a11c58ed49d89660</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>T</type>
      <name>get</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a19c40059a2cde36e5ccdf956c047fc48</anchor>
      <arglist>(const std::string &amp;key, const T &amp;default_value=T{}) const</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; JsonConfig &gt;</type>
      <name>get_array</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a35258e10fcf287fc6b208ace94165f0f</anchor>
      <arglist>(const std::string &amp;key) const</arglist>
    </member>
    <member kind="function">
      <type>JsonConfig</type>
      <name>get_object</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>ae3b6dbcf3d4d55bbf055f13ce47b96bc</anchor>
      <arglist>(const std::string &amp;key) const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>has</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>ad07cb7d747b9c127b5ba8e497cdb55ab</anchor>
      <arglist>(const std::string &amp;key) const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>load_from_file</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>ac31465c0fabe604e02490c2cd79013e8</anchor>
      <arglist>(const std::filesystem::path &amp;file_path)</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>load_from_string</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a87f8ba9f44c6612c51044d4be6ea20c1</anchor>
      <arglist>(const std::string &amp;json_string)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>remove</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a367a34eff96db70c229fbaa9b79c42bc</anchor>
      <arglist>(const std::string &amp;key)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>save_to_file</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a136337f9472977166b8783a8a231f690</anchor>
      <arglist>(const std::filesystem::path &amp;file_path, int indent=2) const</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a7ade2414afc08314dc9e990eaa3cf842</anchor>
      <arglist>(const std::string &amp;key, const T &amp;value)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_array</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>ae1382f22cd4bbffaa9e07834af05611d</anchor>
      <arglist>(const std::string &amp;key, const std::vector&lt; JsonConfig &gt; &amp;value)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_object</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a9e8e98965f58e2af3aa430c4eb1a9bea</anchor>
      <arglist>(const std::string &amp;key, const JsonConfig &amp;value)</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>to_string</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>af1c15c43950d3fdb9676e232b32b73bc</anchor>
      <arglist>(int indent=2) const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>nlohmann::json</type>
      <name>data_</name>
      <anchorfile>classphone__projection_1_1common_1_1JsonConfig.html</anchorfile>
      <anchor>a9c7b8da7141c91506dcc2f9d87bf9920</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::common::Logger</name>
    <filename>classphone__projection_1_1common_1_1Logger.html</filename>
    <member kind="function">
      <type>LogLevel</type>
      <name>get_level</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>a716c79eb2e3eecae909ec22999e8011e</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>log</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>ad3ce23c0fb7c7dbdcdb84b9e17fd7530</anchor>
      <arglist>(LogLevel level, const char *file, int line, const char *func, fmt::format_string&lt; Args... &gt; fmt, Args &amp;&amp;... args)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_level</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>ab418f89a9389675e21aef236b0589488</anchor>
      <arglist>(LogLevel level)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_pattern</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>ac5967eabcce2792d0c7029f2eef896a1</anchor>
      <arglist>(const std::string &amp;pattern)</arglist>
    </member>
    <member kind="function" static="yes">
      <type>static Logger &amp;</type>
      <name>instance</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>a19e47ae34fef7fadf7c0f9271543482d</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type></type>
      <name>Logger</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>ae7bbce2d4ad7f314bbbc522064dbed2d</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" protection="private" static="yes">
      <type>static const char *</type>
      <name>level_to_string</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>a41d6bd906dc9c21103c1393786eb54d7</anchor>
      <arglist>(LogLevel level)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; LogLevel &gt;</type>
      <name>level_</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>a117f8dc83f30b1819532e972aa89d024</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>adae1ca1cd1ff39ef840c8e6c65eaba87</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>pattern_</name>
      <anchorfile>classphone__projection_1_1common_1_1Logger.html</anchorfile>
      <anchor>a32867e1c8eb3523b5c020a6e6c61481e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::common::ScopedTimer</name>
    <filename>classphone__projection_1_1common_1_1ScopedTimer.html</filename>
    <member kind="typedef">
      <type>std::chrono::high_resolution_clock</type>
      <name>Clock</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>abf696223bcf7530ff2b19420cd2611fb</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>Clock::duration</type>
      <name>Duration</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>a9a5b656a3d3bd972cefebd0e1821c8ee</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>Clock::time_point</type>
      <name>TimePoint</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>ab2e8270f07c6bf8bac0462ae2d786dcc</anchor>
      <arglist></arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>ScopedTimer</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>a509b59eded69aa7d7e3c6b435da8e5f0</anchor>
      <arglist>(const std::string &amp;name, LogLevel level=LogLevel::Debug)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~ScopedTimer</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>ab63b5040abd75331ef1b7aea73eefb61</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>Duration</type>
      <name>elapsed</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>aeff0a4d311fe2c02659544e5fc0ba6aa</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>LogLevel</type>
      <name>level_</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>a80a8df2488f314b48b2c631ec2e696f7</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>name_</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>adac57e3bdf68338d9d7caf3fa0595947</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TimePoint</type>
      <name>start_</name>
      <anchorfile>classphone__projection_1_1common_1_1ScopedTimer.html</anchorfile>
      <anchor>afedca31d0542973d884e4e86ac8dd37f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::common::ThreadPool</name>
    <filename>classphone__projection_1_1common_1_1ThreadPool.html</filename>
    <member kind="function">
      <type></type>
      <name>ThreadPool</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>aad55a4442b4c1abe3832bb7ab2f91170</anchor>
      <arglist>(size_t threads=std::thread::hardware_concurrency())</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~ThreadPool</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>a1ae9d9c8a8906a2ba648f5b4f8d4c009</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>auto</type>
      <name>enqueue</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>aecb04b0711f42c4a08dbd08b0b0f6478</anchor>
      <arglist>(F &amp;&amp;f, Args &amp;&amp;... args) -&gt; std::future&lt; decltype(f(args...))&gt;</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::condition_variable</type>
      <name>condition_</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>a034e98b4e0de85dcb232be5d921d1c9c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>queue_mutex_</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>a3be227cad363ab804a310cdae1afb25e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>stop_</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>a0333f05a772eb8ef07562492dace372a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::queue&lt; std::function&lt; void()&gt; &gt;</type>
      <name>tasks_</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>aa1411e3193dff9d76bca501115f44405</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::vector&lt; std::thread &gt;</type>
      <name>workers_</name>
      <anchorfile>classphone__projection_1_1common_1_1ThreadPool.html</anchorfile>
      <anchor>abf00f67310161356ccdf61adbb7e24c0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::AuthCredentials</name>
    <filename>structphone__projection_1_1core_1_1AuthCredentials.html</filename>
    <member kind="variable">
      <type>std::string</type>
      <name>certificate</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>a73ebabd7d573f8020b201a4f93e7eda8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>custom_data</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>ac8eb495bc53d52298f445514e7fde243</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>AuthMethod</type>
      <name>method</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>a190bb0acdc664dc15727c2af39862bb8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>password</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>ad2bcc0be2a240b2afae1ae1f67ac8c88</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>private_key</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>a560ea756309236c8131c214a3de17b93</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::milliseconds</type>
      <name>timeout</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>acc0b59f288f7c6ac28e2ffdf3a795b25</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>token</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>a2df5739cb1587fc9bd8d09ab78f41869</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>username</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthCredentials.html</anchorfile>
      <anchor>ac1a82d55fa53ffb354663d55a200257b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::AuthenticationManagerImpl</name>
    <filename>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</filename>
    <base>phone_projection::core::IAuthenticationManager</base>
    <class kind="struct">phone_projection::core::AuthenticationManagerImpl::AuthInfo</class>
    <member kind="function">
      <type></type>
      <name>AuthenticationManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>ae928c042511567c30854834c63d586c8</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~AuthenticationManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a2512f95b62b511ddff85d1028e1b2f6d</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>cancel_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a6316da7eb66b09775c4ea0c952e44bd4</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; AuthState &gt;</type>
      <name>get_auth_state</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>ab2a959924c42b0b2981877d7c061dd0a</anchor>
      <arglist>(const std::string &amp;session_id) const override</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; AuthMethod &gt;</type>
      <name>get_supported_methods</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a6fb884774b8aaa0b8c2877e4acef28d8</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a6f969173b505457c8e9a7fcc6bc06c7f</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_auth_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a8b63c9281ecdcb6b7f88caabc29b6f05</anchor>
      <arglist>(AuthCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_supported_methods</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>aa22ded910cb60c24e224635afcb57ed8</anchor>
      <arglist>(const std::vector&lt; AuthMethod &gt; &amp;methods) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a20ed9bc51e959919fd7eff4fadc066ef</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>simulate_auth_result</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a75f5f93befa6b8911534a502eac09b5f</anchor>
      <arglist>(const std::string &amp;session_id, const AuthResult &amp;result) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>start_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>ab48bb1e69539dae6a5ab5f285c6a7335</anchor>
      <arglist>(const std::string &amp;session_id, const AuthCredentials &amp;credentials) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; AuthResult &gt;</type>
      <name>verify_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a0438c1d26c18cab54816461c85b000fc</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>notify_auth_event</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a2d041e97e3f67ad8b37564c689937364</anchor>
      <arglist>(const std::string &amp;session_id, AuthState state, const std::string &amp;message)</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>start_async_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a7e7b94ace311c08f299de96d385714ce</anchor>
      <arglist>(const std::string &amp;session_id)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::vector&lt; std::thread &gt;</type>
      <name>async_threads_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a5f8588e2e20b5a73fa5fa9515a0dcea0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>AuthCallback</type>
      <name>auth_callback_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>adfce3ec0f486d80982410af371bb42bd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; std::string, AuthInfo &gt;</type>
      <name>authentications_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a332099584a9189dc95affe6ec616ddcc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>initialized_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a2168b446dc97d51ffb00235d69c6047f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a90fe4a3a35e04f5d1885b5d76951a09b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>stop_async_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>a02e3ebe6e47dbe2857db5bd0a11a2c9b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::vector&lt; AuthMethod &gt;</type>
      <name>supported_methods_</name>
      <anchorfile>classphone__projection_1_1core_1_1AuthenticationManagerImpl.html</anchorfile>
      <anchor>acbe4f0e3ff9885958a4eb7b9062f2e10</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::AuthenticationManagerImpl::AuthInfo</name>
    <filename>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</filename>
    <member kind="variable">
      <type>AuthCredentials</type>
      <name>credentials</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a0fe008fcb8ffa13c0e75f7da706ebfc2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>error_message</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a3163fcde8af4044475684cc36ac1c68a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::system_clock::time_point</type>
      <name>expires_at</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a33b54f8689a45783569ce6728181464c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a568952925eaff6a64c2454aa03aca242</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_token</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a4f32d985cb2fa9357add67b5c4948e79</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::steady_clock::time_point</type>
      <name>start_time</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a7db626260c90807e14ee986e1f91ead1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>AuthState</type>
      <name>state</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthenticationManagerImpl_1_1AuthInfo.html</anchorfile>
      <anchor>a45d9e961ac46e4f7edbe3e347d265728</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::AuthEvent</name>
    <filename>structphone__projection_1_1core_1_1AuthEvent.html</filename>
    <member kind="variable">
      <type>std::string</type>
      <name>message</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthEvent.html</anchorfile>
      <anchor>a19898c8ad425e2c65bda48191071533d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthEvent.html</anchorfile>
      <anchor>ade5ad3c95fda9876f2f6f451477299eb</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>AuthState</type>
      <name>state</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthEvent.html</anchorfile>
      <anchor>a0af26f3145de9943ccb3859f05c37216</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::steady_clock::time_point</type>
      <name>timestamp</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthEvent.html</anchorfile>
      <anchor>a6eaa94b235930e293361090794b93990</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::AuthResult</name>
    <filename>structphone__projection_1_1core_1_1AuthResult.html</filename>
    <member kind="variable">
      <type>std::string</type>
      <name>error_message</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthResult.html</anchorfile>
      <anchor>a41ca2fdb4516b1587a76b3bdcc3d7b54</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::system_clock::time_point</type>
      <name>expires_at</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthResult.html</anchorfile>
      <anchor>ab075badd7242081e64c2c714a4e1fa4d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_token</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthResult.html</anchorfile>
      <anchor>a5a0c37f523858b5ac9cc4cbbaa5ad948</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>AuthState</type>
      <name>state</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthResult.html</anchorfile>
      <anchor>ab6a33e60d621a10b761b4d8a545ee19e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>success</name>
      <anchorfile>structphone__projection_1_1core_1_1AuthResult.html</anchorfile>
      <anchor>aea456e6b1dc8df8fbae94993201cf7c9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::Capabilities</name>
    <filename>structphone__projection_1_1core_1_1Capabilities.html</filename>
    <member kind="variable">
      <type>uint32_t</type>
      <name>max_video_height</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>ad6bbf4c3a361d71cad94cad7e035b6b8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>uint32_t</type>
      <name>max_video_width</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a62cca13af7bc2718106aa0eadb2c2dd0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::vector&lt; std::string &gt;</type>
      <name>supported_codecs</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>af3b9640cd2a0e9747a73753247b02dca</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::vector&lt; std::string &gt;</type>
      <name>supported_templates</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>ad90b00508d210c81364d22a75544bf18</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_audio</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a520327af07e295f6659d04de0256df29</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_keyboard</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>ad90a64efa0cb9c9251b4367b08ac8818</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_navigation</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a4f2ddb222dc9a6d9b570a3d656b5c085</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_rotary</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a607201aabca0b984f65836566293afbe</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_touch</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a724ec6e96c17a29cd326bbee25168f58</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_video</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a1176a47d6f3887395ffda9ff0abfc7d5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>supports_voice</name>
      <anchorfile>structphone__projection_1_1core_1_1Capabilities.html</anchorfile>
      <anchor>a082dfdd64f22f11dee39498708ab33e2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ConfigManagerImpl</name>
    <filename>classphone__projection_1_1core_1_1ConfigManagerImpl.html</filename>
    <base>phone_projection::core::IConfigurationManager</base>
    <member kind="function">
      <type></type>
      <name>ConfigManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>ad2a38d6f6d475c613fe983aed2815713</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~ConfigManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>ab6b9c70bd868b207e8d4ed53b618c11b</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>add_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a955bc8c2dd7a41af402d5c621d6538b8</anchor>
      <arglist>(const std::string &amp;profile_id, const VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; VehicleProfile &gt;</type>
      <name>get_active_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>aec6ef041a3d4fa6a0a6ac91c9a9cb399</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; std::string &gt;</type>
      <name>get_platform_config</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>ac79e6aa9d8612151f4c8e678094bc83c</anchor>
      <arglist>(const std::string &amp;platform, const std::string &amp;key) const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; VehicleProfile &gt;</type>
      <name>get_vehicle_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>afeab25c5b4ca40c7a345a118ea30142a</anchor>
      <arglist>(const std::string &amp;profile_id) const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>load_config</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>ab1364ea437770c70a74af556bf3ab68e</anchor>
      <arglist>(const std::string &amp;config_path) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_config_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a0454a9fc06a79ac39d3676b5fb8139f0</anchor>
      <arglist>(ConfigChangeCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>set_active_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a01e825e3dc91c39cd6a13ddd209544c5</anchor>
      <arglist>(const std::string &amp;profile_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>set_platform_config</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a81a2d05da58d096b9328e631f3a964f7</anchor>
      <arglist>(const std::string &amp;platform, const std::string &amp;key, const std::string &amp;value) override</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>parse_config</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a7ac12c35c75080af93e72d8cea8b9db2</anchor>
      <arglist>(const nlohmann::json &amp;json)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::optional&lt; std::string &gt;</type>
      <name>active_profile_</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>ad39c378edc277da2e8b8ba4c49a11c73</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ConfigChangeCallback</type>
      <name>config_callback_</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>ab939fb0c1f551ba1877ed69d1e83179c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>config_file_path_</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>acda6b92a652258139d907dcc4ce93235</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a2dda397ef986823c9c6804dcfd0d65fa</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; std::string, std::unordered_map&lt; std::string, std::string &gt; &gt;</type>
      <name>platform_configs_</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>af358d7f1115fb17c691dcab70159c751</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; std::string, VehicleProfile &gt;</type>
      <name>profiles_</name>
      <anchorfile>classphone__projection_1_1core_1_1ConfigManagerImpl.html</anchorfile>
      <anchor>a1d692a68bbc5066ac4c0d1b96dd0bfdb</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::DiagnosticEvent</name>
    <filename>structphone__projection_1_1core_1_1DiagnosticEvent.html</filename>
    <member kind="function">
      <type>nlohmann::json</type>
      <name>to_json</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>a7f9a40035734e40888c6775d77bbc345</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>component</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>a557b793a2dc1d6513f5716875e306487</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>nlohmann::json</type>
      <name>data</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>a0b0e2a198c768cd226c4c40b7529f8c0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::microseconds</type>
      <name>duration</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>aae80eb3b15da42da5e25470fdd02e559</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>event_name</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>ad7515ee9d6669c32d760731260a77775</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>afbd3c2d8eda38d35c85cccce6196fdff</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::system_clock::time_point</type>
      <name>timestamp</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>a0db1a423b5b4dabc6bbea841c0547bf9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>DiagnosticEventType</type>
      <name>type</name>
      <anchorfile>structphone__projection_1_1core_1_1DiagnosticEvent.html</anchorfile>
      <anchor>a0b48f64138f6cbb30a0898fe27691556</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ErrorHandlerImpl</name>
    <filename>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</filename>
    <base>phone_projection::core::IErrorHandler</base>
    <member kind="function">
      <type></type>
      <name>ErrorHandlerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>a26d49b3f4bcd5c2a3f4d42327ee95d68</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~ErrorHandlerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>ab2ce12fc6b44b3f032c1c493e28ec5eb</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>clear_error</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>ad35ec4c625d73508c76f24348218bdf9</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>std::optional&lt; std::pair&lt; ErrorCode, std::string &gt; &gt;</type>
      <name>get_last_error</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>a66cfa5da1af995f9843a0e8dafe52c90</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_error_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>a029b480310720bb6b1d925b761eb97b6</anchor>
      <arglist>(ErrorCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>report_error</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>ac308b3f2db4bb2e2dce108fece219197</anchor>
      <arglist>(ErrorCode code, const std::string &amp;context, const std::string &amp;message) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ErrorCallback</type>
      <name>error_callback_</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>af70fa9dddfd34a54d71db8f406fd18ca</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::optional&lt; std::pair&lt; ErrorCode, std::string &gt; &gt;</type>
      <name>last_error_</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>acc9f2695a8766fd25a8fa1024db63cdc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1ErrorHandlerImpl.html</anchorfile>
      <anchor>a35f884888d6a1a95f7b5b8531393dd31</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::Event</name>
    <filename>structphone__projection_1_1core_1_1Event.html</filename>
    <member kind="function">
      <type></type>
      <name>Event</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>a07e18d833a6fae76b1f4daacc7b132dd</anchor>
      <arglist>(EventType t, const std::string &amp;sid=&quot;&quot;, const std::string &amp;src=&quot;core&quot;)</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~Event</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>ac41aa0756a959a14c2e575af0d999c1f</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual std::string</type>
      <name>get_details</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>aa0fa6152c2054ba3cf95217ae3c3ea6e</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>a8c954b1d746cfb46761546babe898fe6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>source</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>a00d9646cfdbe06ee506db88beffa0412</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::steady_clock::time_point</type>
      <name>timestamp</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>a30249c72eba2e9d5e29ee822a44baeef</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>EventType</type>
      <name>type</name>
      <anchorfile>structphone__projection_1_1core_1_1Event.html</anchorfile>
      <anchor>af48510fd3ab5e0368d20c7ee1b2fb8f3</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::EventRouterImpl</name>
    <filename>classphone__projection_1_1core_1_1EventRouterImpl.html</filename>
    <base>phone_projection::core::IEventRouter</base>
    <member kind="function">
      <type></type>
      <name>EventRouterImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>abfa1c64695b5962d2c3745be8c2fe94a</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~EventRouterImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>ad4054d8024bde4ed57c850935cbcbc4f</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>publish</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>af0f90f3f56952c9406b660f0536d8f6b</anchor>
      <arglist>(const Event &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>publish_async</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>ac806cec63744f9e6ab43b722e052b3cb</anchor>
      <arglist>(std::unique_ptr&lt; Event &gt; event) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; SubscriptionToken &gt;</type>
      <name>subscribe</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>a3ad0603763d64a6e6cfe2b3ae15c34be</anchor>
      <arglist>(EventType type, EventHandler handler) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>unsubscribe</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>abff1eab5906a101a46605a3275784735</anchor>
      <arglist>(SubscriptionToken token) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>a293f6d4b3fba180e9920e413c0f9b830</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; SubscriptionToken &gt;</type>
      <name>next_token_</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>a6fa984e033c028fbfa13eace823d0c2e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; EventType, std::vector&lt; SubscriptionToken &gt; &gt;</type>
      <name>subscribers_</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>ac05ac41a0ce00ac3d33042deecfe9843</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; SubscriptionToken, SubscriptionEntry &gt;</type>
      <name>subscriptions_</name>
      <anchorfile>classphone__projection_1_1core_1_1EventRouterImpl.html</anchorfile>
      <anchor>a7a557f485423bde192959da00ffab77a</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IAuthenticationManager</name>
    <filename>classphone__projection_1_1core_1_1IAuthenticationManager.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(const AuthEvent &amp;)&gt;</type>
      <name>AuthCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>ac94505dc7cc1d0648b1361969deb7178</anchor>
      <arglist></arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IAuthenticationManager</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a5a0224e9e97aeedfae63f4aee2c05206</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>cancel_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a3636b2605012b32bc0b58cd723a9d516</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; AuthState &gt;</type>
      <name>get_auth_state</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a484c2e09ca534c6ca156a607bc202691</anchor>
      <arglist>(const std::string &amp;session_id) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::vector&lt; AuthMethod &gt;</type>
      <name>get_supported_methods</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a5d42515c7da23441a16dc5b2e4801250</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a2922195a6d7fa5416e008b4d27ad7fa4</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_auth_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>ac4fcc7682e145079890a76aed8d7604e</anchor>
      <arglist>(AuthCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>set_supported_methods</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>ad9915ae2f4eab24325f83b9a9e3d5935</anchor>
      <arglist>(const std::vector&lt; AuthMethod &gt; &amp;methods)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a283512c165196b09532713cd6c26d0c9</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>simulate_auth_result</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>acbcda99237ea4a628282a5fcea36cab4</anchor>
      <arglist>(const std::string &amp;session_id, const AuthResult &amp;result)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>start_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>a4d56f5a323253fd6884fe311f832668e</anchor>
      <arglist>(const std::string &amp;session_id, const AuthCredentials &amp;credentials)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; AuthResult &gt;</type>
      <name>verify_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1IAuthenticationManager.html</anchorfile>
      <anchor>ab6690bde43bae6cbe3d78169da6f1ad9</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ICapabilityProvider</name>
    <filename>classphone__projection_1_1core_1_1ICapabilityProvider.html</filename>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ICapabilityProvider</name>
      <anchorfile>classphone__projection_1_1core_1_1ICapabilityProvider.html</anchorfile>
      <anchor>a8f0234b7f65d1f04b89290461f263163</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual const Capabilities &amp;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1core_1_1ICapabilityProvider.html</anchorfile>
      <anchor>ae1c93660fe7cb16198c090b09d4727a5</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; Capabilities &gt;</type>
      <name>negotiate_capabilities</name>
      <anchorfile>classphone__projection_1_1core_1_1ICapabilityProvider.html</anchorfile>
      <anchor>a529a5c9d66d717eb0ae70e6ddf1545ec</anchor>
      <arglist>(const Capabilities &amp;requested)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual bool</type>
      <name>supports</name>
      <anchorfile>classphone__projection_1_1core_1_1ICapabilityProvider.html</anchorfile>
      <anchor>a59133a536f328a041bc7de9ca4ea09f2</anchor>
      <arglist>(const std::string &amp;capability_name) const =0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IConfigurationManager</name>
    <filename>classphone__projection_1_1core_1_1IConfigurationManager.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(const std::string &amp;, const std::string &amp;)&gt;</type>
      <name>ConfigChangeCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>ae412fbc7c7f8914252a6418e47a06808</anchor>
      <arglist></arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IConfigurationManager</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>ac9243c5eb65930bc76e5764a257cc1fe</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>add_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>ad475a6361eaea0fce84ab5370b67bb65</anchor>
      <arglist>(const std::string &amp;profile_id, const VehicleProfile &amp;profile)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; VehicleProfile &gt;</type>
      <name>get_active_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>a5d577c1d52b4e75878e34dad67447b59</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; std::string &gt;</type>
      <name>get_platform_config</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>a5bef82f1cb295b84d13b7889d4a4276a</anchor>
      <arglist>(const std::string &amp;platform, const std::string &amp;key) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; VehicleProfile &gt;</type>
      <name>get_vehicle_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>a6fa957d2aa621b477bb813d129d630d4</anchor>
      <arglist>(const std::string &amp;profile_id) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>load_config</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>ae79776e5cdc4c673d14aa456775aeb58</anchor>
      <arglist>(const std::string &amp;config_path)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_config_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>a22202457f53114582badbb32b9a74266</anchor>
      <arglist>(ConfigChangeCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>set_active_profile</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>a6a9790c796b8e6f5bf20cf3dd6c88903</anchor>
      <arglist>(const std::string &amp;profile_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>set_platform_config</name>
      <anchorfile>classphone__projection_1_1core_1_1IConfigurationManager.html</anchorfile>
      <anchor>a9fb61bcd692374f6b6a14a0dfae04bba</anchor>
      <arglist>(const std::string &amp;platform, const std::string &amp;key, const std::string &amp;value)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IConnectionManager</name>
    <filename>classphone__projection_1_1core_1_1IConnectionManager.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(State, State, std::optional&lt; ErrorCode &gt;)&gt;</type>
      <name>ConnectionCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>ae9f399cbf897bd2cd59bed1a067fc23e</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>std::function&lt; void(const Capabilities &amp;negotiated_caps)&gt;</type>
      <name>ConnectionCompleteCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>ae5af7e76f1af87580d0c76d8e04fb07a</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>std::function&lt; void(const std::vector&lt; uint8_t &gt; &amp;)&gt;</type>
      <name>DataCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a3ddf0b9f50975a894b22b0a3f805daf2</anchor>
      <arglist></arglist>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>State</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a20670dad78f0891ccba07dbe3b474814</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1core_1_1IConnectionManager.html" anchor="a20670dad78f0891ccba07dbe3b474814aef70e46fd3bbc21e3e1f0b6815e750c0">Disconnected</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IConnectionManager.html" anchor="a20670dad78f0891ccba07dbe3b474814ae321c53b354930ba96f0243e652df458">Connecting</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IConnectionManager.html" anchor="a20670dad78f0891ccba07dbe3b474814a2ec0d16e4ca169baedb9b2d50ec5c6d7">Connected</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IConnectionManager.html" anchor="a20670dad78f0891ccba07dbe3b474814a10b0501000c144cb2a7424bd45e1bcde">Disconnecting</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IConnectionManager.html" anchor="a20670dad78f0891ccba07dbe3b474814a902b0d55fddef6f8d651fe1035b7d4bd">Error</enumvalue>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IConnectionManager</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>ad45049f152958af6c1ad4bcee973a1c7</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a87ef3e093b6fafe1d3e46b387f7897fc</anchor>
      <arglist>(const VehicleProfile &amp;profile)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a7f70b916e0531d0bf3dd9836f14fabbc</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual State</type>
      <name>get_state</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a4be8f8e9f22f4df0543f2d30e833e54c</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a3570fe1cb699b25057be378afcad931f</anchor>
      <arglist>(ConnectionCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_connection_complete_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>a0672ccc84a96fc1deef0155fa37c4d68</anchor>
      <arglist>(ConnectionCompleteCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_data_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>aba129d9fb693b7f12c41baf4823cc0d2</anchor>
      <arglist>(DataCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>send_data</name>
      <anchorfile>classphone__projection_1_1core_1_1IConnectionManager.html</anchorfile>
      <anchor>ae9bbdb0c5815157750001f856c7d7dc8</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IErrorHandler</name>
    <filename>classphone__projection_1_1core_1_1IErrorHandler.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(ErrorCode, const std::string &amp;, const std::string &amp;)&gt;</type>
      <name>ErrorCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IErrorHandler.html</anchorfile>
      <anchor>ad9e9989195cc1b7b0b3acb9124133a51</anchor>
      <arglist></arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IErrorHandler</name>
      <anchorfile>classphone__projection_1_1core_1_1IErrorHandler.html</anchorfile>
      <anchor>a8659df9e68485e9dfb2872c272b6213b</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>clear_error</name>
      <anchorfile>classphone__projection_1_1core_1_1IErrorHandler.html</anchorfile>
      <anchor>a0e4912f6e4b1b8947aba1838ad88d75c</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::optional&lt; std::pair&lt; ErrorCode, std::string &gt; &gt;</type>
      <name>get_last_error</name>
      <anchorfile>classphone__projection_1_1core_1_1IErrorHandler.html</anchorfile>
      <anchor>afbc18817ac3daaa5dc3b1e4c611581c5</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_error_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IErrorHandler.html</anchorfile>
      <anchor>a18ed886a8abe3939bffd0810156e515c</anchor>
      <arglist>(ErrorCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>report_error</name>
      <anchorfile>classphone__projection_1_1core_1_1IErrorHandler.html</anchorfile>
      <anchor>af5e5c2c800f64d78dbce9b877d4ef4d0</anchor>
      <arglist>(ErrorCode code, const std::string &amp;context, const std::string &amp;message)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IEventRouter</name>
    <filename>classphone__projection_1_1core_1_1IEventRouter.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(const Event &amp;)&gt;</type>
      <name>EventHandler</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>ab08d5ca97762768b29cd89af08c2b5ad</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>uint64_t</type>
      <name>SubscriptionToken</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>ad89c28f898e1b80ddb5e8e3ee9cca132</anchor>
      <arglist></arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IEventRouter</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>a5bc3ec4c66a0dc5ab95d7479a31a5844</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>publish</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>a5b14e31831752cdb36d4781707367099</anchor>
      <arglist>(const Event &amp;event)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>publish_async</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>a9ee7db1bc804aba045809e00c47d942e</anchor>
      <arglist>(std::unique_ptr&lt; Event &gt; event)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; SubscriptionToken &gt;</type>
      <name>subscribe</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>a75f54bc1ef3de8f016a7819ed28542b8</anchor>
      <arglist>(EventType type, EventHandler handler)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>unsubscribe</name>
      <anchorfile>classphone__projection_1_1core_1_1IEventRouter.html</anchorfile>
      <anchor>a8098110663d24879b3f6b0652663353f</anchor>
      <arglist>(SubscriptionToken token)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IInputHandler</name>
    <filename>classphone__projection_1_1core_1_1IInputHandler.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(const Event &amp;)&gt;</type>
      <name>InputCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>af9be9eb816e0b2faf563a9ca592d8620</anchor>
      <arglist></arglist>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>InputType</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>a6773518a883a8e500ae1631e8c66ccfe</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1core_1_1IInputHandler.html" anchor="a6773518a883a8e500ae1631e8c66ccfeaf0f31c9700c6b10d8a20dc487b2ae6a8">Touch</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IInputHandler.html" anchor="a6773518a883a8e500ae1631e8c66ccfeacd81a468b2dc4b2e6178db75e74733fe">Rotary</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IInputHandler.html" anchor="a6773518a883a8e500ae1631e8c66ccfea6ce4d85a628a88bbdb3ac24a8e5a9c2e">Keyboard</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IInputHandler.html" anchor="a6773518a883a8e500ae1631e8c66ccfead7a3fdf1351b72249a47454751549deb">Voice</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IInputHandler.html" anchor="a6773518a883a8e500ae1631e8c66ccfea90c9e4d15d4fb3772c68e707011df53b">HardwareKey</enumvalue>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IInputHandler</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>ac9e5b4b0e520190e054f31e5467013ce</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::vector&lt; InputType &gt;</type>
      <name>get_supported_input_types</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>aa343a22bd088cad0986fa231036ad564</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>a2562938b9f0fc1deab702997e9a805de</anchor>
      <arglist>(InputCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>send_input</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>a4d9bff4f42bce0cec80585a916a94ff4</anchor>
      <arglist>(const Event &amp;event)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>set_focus</name>
      <anchorfile>classphone__projection_1_1core_1_1IInputHandler.html</anchorfile>
      <anchor>a55e92f0662dba48aca1882c778613e5b</anchor>
      <arglist>(bool focused)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ILifecycleManager</name>
    <filename>classphone__projection_1_1core_1_1ILifecycleManager.html</filename>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ILifecycleManager</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>af1ed83e84325329677efdf4f4520a3b1</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::optional&lt; std::string &gt;</type>
      <name>get_active_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>ab32ad2729b4cbfe6b4463ae5201e4253</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IPlatformAdapter *</type>
      <name>get_active_adapter_instance</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>abfb086f1e15a65e75968c4c28f5328b0</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual ICapabilityProvider *</type>
      <name>get_capability_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>aa82b682decb9fd8caa787f28196cdcd3</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IConnectionManager *</type>
      <name>get_connection_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>adf7e4bf741f3faf8a1aa5209b127024d</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IInputHandler *</type>
      <name>get_input_handler</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>a9feae301bbde3b6fb5008aa77f0b0858</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::vector&lt; std::string &gt;</type>
      <name>get_loaded_adapters</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>a1b5dd47d168a73e3898b4b29d79b23c2</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IResourceManager *</type>
      <name>get_resource_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>aff76e530789612c44485509d56d2fa72</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IUiRenderer *</type>
      <name>get_ui_renderer</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>a05a55a241f859ffa823e01eaafd916de</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>ac3e408618e141587d2ee0e15454b9782</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual bool</type>
      <name>is_initialized</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>aa059883763e43051036abd696aba72e0</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>load_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>ac8f91a0d789374c71af57e3fb9015f88</anchor>
      <arglist>(const std::string &amp;adapter_name)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>set_active_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>a6e86f63bf11d32b8c2c73e28980d4f3e</anchor>
      <arglist>(const std::string &amp;adapter_name)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>a16108dd8a05466f6ff2cae5f3fad3b1e</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>unload_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1ILifecycleManager.html</anchorfile>
      <anchor>ad679516e6ead7a7ba381f17bebade6c0</anchor>
      <arglist>(const std::string &amp;adapter_name)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ILoggingDiagnosticsManager</name>
    <filename>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</filename>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ILoggingDiagnosticsManager</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>abe76fc2b8b28e8cceeb70cee4f225f38</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>clear</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>aa9d0a3b086169d01d09fdeb76025f360</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>export_diagnostics</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a8f50032d11b128dc8dd6d619285e9422</anchor>
      <arglist>(const std::string &amp;file_path, const std::string &amp;session_id=&quot;&quot;)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>export_performance_metrics</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>ac41a7c081b33a11ad9deba94911d04f1</anchor>
      <arglist>(const std::string &amp;file_path)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::string</type>
      <name>get_log_file_path</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>ac1a489b3de98e19da686b989f58eda7e</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual common::LogLevel</type>
      <name>get_module_level</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>af64c95ad41ae96de0af48632749982f4</anchor>
      <arglist>(const std::string &amp;module) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual PerformanceMetrics</type>
      <name>get_performance_metrics</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>accf7be6d2160fa8c3cc0f3fe633f78f8</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::vector&lt; DiagnosticEvent &gt;</type>
      <name>get_recent_diagnostics</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a20ed06a1e030d02822624995b0c2d7ac</anchor>
      <arglist>(size_t count=100, const std::string &amp;session_id=&quot;&quot;)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::vector&lt; LogEntry &gt;</type>
      <name>get_recent_logs</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a36eb2e2eb1d55d02ee449c30171ccb06</anchor>
      <arglist>(size_t count=100, const std::string &amp;module=&quot;&quot;, common::LogLevel min_level=common::LogLevel::Trace)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a279276b372b9393974b09d0a3798d073</anchor>
      <arglist>(const LogRotationConfig &amp;config={})=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual bool</type>
      <name>is_initialized</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>af5999842d2dc35fdd87132cdbd189d3c</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>log</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a2fb8478549bdfba470b89577790d5ef1</anchor>
      <arglist>(const LogEntry &amp;entry)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>record_diagnostic</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>afdec9ae83004d936065d349be83af86c</anchor>
      <arglist>(const DiagnosticEvent &amp;event)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>record_performance_metric</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a2683039a7e4e99a85406f4039aa4df4f</anchor>
      <arglist>(const std::string &amp;component, const std::string &amp;metric_name, double value, const std::string &amp;unit=&quot;&quot;)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_diagnostic_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a12fdac29cb1e55ae9649e5922ba31c54</anchor>
      <arglist>(DiagnosticCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>set_module_level</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>a0445eb73eb750d724bf663ec276060fa</anchor>
      <arglist>(const std::string &amp;module, common::LogLevel level)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>aba58d7f98650bdce5570ee3506ad991e</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::unique_ptr&lt; class ITimedOperation &gt;</type>
      <name>start_timed_operation</name>
      <anchorfile>classphone__projection_1_1core_1_1ILoggingDiagnosticsManager.html</anchorfile>
      <anchor>aba6de1ebd75e514f280387b4b389a3b9</anchor>
      <arglist>(const std::string &amp;component, const std::string &amp;operation_name)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IPlatformAdapter</name>
    <filename>classphone__projection_1_1core_1_1IPlatformAdapter.html</filename>
    <class kind="struct">phone_projection::core::IPlatformAdapter::Metadata</class>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IPlatformAdapter</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>aa22f5b993188f988c26290cbbacf0f94</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual class ICapabilityProvider *</type>
      <name>get_capability_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>a3ff5b2f7401a9e729c44db323fecc3da</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual class IConnectionManager *</type>
      <name>get_connection_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>ab4b9742c698d4d807066bd19dea41be6</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual class IInputHandler *</type>
      <name>get_input_handler</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>a35bad757424d8a7759d65e0b13e36b00</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual const Metadata &amp;</type>
      <name>get_metadata</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>a8b6c669c9717315e1ca544d69e68be6f</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual class IResourceManager *</type>
      <name>get_resource_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>a288addbaec4c53cc90b4a8289b93343f</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual class IUiRenderer *</type>
      <name>get_ui_renderer</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>adf9e08d108e1be139f9948ffc95c86e8</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>aba4718a0c7bf96257c36f60b094a871e</anchor>
      <arglist>(const std::string &amp;config)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1IPlatformAdapter.html</anchorfile>
      <anchor>a6536b996b8481eb4a49e0698982aa07a</anchor>
      <arglist>()=0</arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::IPlatformAdapter::Metadata</name>
    <filename>structphone__projection_1_1core_1_1IPlatformAdapter_1_1Metadata.html</filename>
    <member kind="variable">
      <type>std::string</type>
      <name>description</name>
      <anchorfile>structphone__projection_1_1core_1_1IPlatformAdapter_1_1Metadata.html</anchorfile>
      <anchor>a44c8f109e6202493ef066fce12a90f7d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>Capabilities</type>
      <name>max_capabilities</name>
      <anchorfile>structphone__projection_1_1core_1_1IPlatformAdapter_1_1Metadata.html</anchorfile>
      <anchor>aacdff568a5937a462a0548473ed57f82</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>name</name>
      <anchorfile>structphone__projection_1_1core_1_1IPlatformAdapter_1_1Metadata.html</anchorfile>
      <anchor>a92b6b084400758658ffd29520253c23e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::vector&lt; std::string &gt;</type>
      <name>supported_transports</name>
      <anchorfile>structphone__projection_1_1core_1_1IPlatformAdapter_1_1Metadata.html</anchorfile>
      <anchor>aec87fe698eb8599ad3109d9184ca9e95</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>version</name>
      <anchorfile>structphone__projection_1_1core_1_1IPlatformAdapter_1_1Metadata.html</anchorfile>
      <anchor>ad0d64055ac448a2b847e1c3eea0f40c7</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IProjectionMiddleware</name>
    <filename>classphone__projection_1_1core_1_1IProjectionMiddleware.html</filename>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IProjectionMiddleware</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a4199cbb83b43f0b6038501a8e4da868c</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IAuthenticationManager *</type>
      <name>auth_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>ac874e5f946b88e6f02c51239069f1270</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IConfigurationManager *</type>
      <name>config_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a7d74dddbd2de485930f4d3b9f1c10c9a</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; std::string &gt;</type>
      <name>create_and_connect_session</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>afb6ce4f7eaa6abfbf278f06798d8f69e</anchor>
      <arglist>(const VehicleProfile &amp;profile)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IErrorHandler *</type>
      <name>error_handler</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a1f1e84f0e3b9d36f108f4edeb4eaed24</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual IEventRouter *</type>
      <name>event_router</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>aa197bb406540adecdeeb64c3b73a0354</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::string</type>
      <name>get_version</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>ae2efc70cfd3829c7e81bb886f8991c12</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual ILifecycleManager *</type>
      <name>lifecycle_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a2c4adaf4fd6f02bb7556e741674fb35a</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>release_resource</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a8a12f3f6baab67664e409a7a78572a1d</anchor>
      <arglist>(const std::string &amp;token)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a9a82bf5ae0ec00f2ebffd27768229820</anchor>
      <arglist>(IUiRenderer::TemplateType type, const std::string &amp;json_payload)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; IResourceManager::ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>af0ee83acdb5802a742f3081111da901b</anchor>
      <arglist>(IResourceManager::ResourceType type, const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual ISessionManager *</type>
      <name>session_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a340911ac67f7b17a4937d27abc98221a</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>simulate_auth_failure</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>ad24b720693ff9ed7f766fb5e1d2ae411</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>simulate_connection_failure</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a745789d28ed7793330c85a10aca1bac2</anchor>
      <arglist>(ErrorCode error=ErrorCode::ConnectionFailed)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>simulate_input_event</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>a18a73228e9d7d9018861b9eae78f4a85</anchor>
      <arglist>(const std::string &amp;session_id, const Event &amp;event)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>simulate_link_loss</name>
      <anchorfile>classphone__projection_1_1core_1_1IProjectionMiddleware.html</anchorfile>
      <anchor>ad2d6fd01178b1caa9125232ee5b55bcb</anchor>
      <arglist>()=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IResourceManager</name>
    <filename>classphone__projection_1_1core_1_1IResourceManager.html</filename>
    <class kind="struct">phone_projection::core::IResourceManager::ResourceGrant</class>
    <member kind="typedef">
      <type>std::function&lt; void(ResourceType, bool)&gt;</type>
      <name>ResourceCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>a660dcb882d0388c097cfcda7ba26306f</anchor>
      <arglist></arglist>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>ResourceType</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>a59fd04593a4c2116469cdece1e836f9d</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1core_1_1IResourceManager.html" anchor="a59fd04593a4c2116469cdece1e836f9da013bc71b6416ac55d5756166f85b86b0">AudioFocus</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IResourceManager.html" anchor="a59fd04593a4c2116469cdece1e836f9dac7b5466187a23d19a3d4971e09e59dc9">VideoSurface</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IResourceManager.html" anchor="a59fd04593a4c2116469cdece1e836f9daa708527742c72148fefdf3cb97b0f5c5">NavigationFocus</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IResourceManager.html" anchor="a59fd04593a4c2116469cdece1e836f9daf84b673adfcb849bf7d2175097942cf9">InputFocus</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IResourceManager.html" anchor="a59fd04593a4c2116469cdece1e836f9da1ce7afaf9827879ccf4906fbbff412ca">SensorAccess</enumvalue>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IResourceManager</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>a8d9d323c37f5adc3f596149d45ff7db2</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual bool</type>
      <name>is_resource_available</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>a7e8eb325f4e01976e4e7776699ec6511</anchor>
      <arglist>(ResourceType type) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>a277a044c5c94200b55765efc4673f83d</anchor>
      <arglist>(ResourceCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>release_resource</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>a82fee10847fa743c774462625a066212</anchor>
      <arglist>(const std::string &amp;token)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1core_1_1IResourceManager.html</anchorfile>
      <anchor>abdf544a4ca78416e79d09778a155cf44</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id)=0</arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::IResourceManager::ResourceGrant</name>
    <filename>structphone__projection_1_1core_1_1IResourceManager_1_1ResourceGrant.html</filename>
    <member kind="variable">
      <type>bool</type>
      <name>granted</name>
      <anchorfile>structphone__projection_1_1core_1_1IResourceManager_1_1ResourceGrant.html</anchorfile>
      <anchor>a627f8ff0f459a8110eb4aaf5c68b843a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::milliseconds</type>
      <name>timeout</name>
      <anchorfile>structphone__projection_1_1core_1_1IResourceManager_1_1ResourceGrant.html</anchorfile>
      <anchor>a525858761c9b9d691dfd4e2893c7381f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>token</name>
      <anchorfile>structphone__projection_1_1core_1_1IResourceManager_1_1ResourceGrant.html</anchorfile>
      <anchor>a13835bb93034c52fc5f1c971b56b8227</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>ResourceType</type>
      <name>type</name>
      <anchorfile>structphone__projection_1_1core_1_1IResourceManager_1_1ResourceGrant.html</anchorfile>
      <anchor>ae0aeffcc43592a37c59f55f14cb3baab</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ISessionManager</name>
    <filename>classphone__projection_1_1core_1_1ISessionManager.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(const std::string &amp;, SessionState, SessionState)&gt;</type>
      <name>SessionStateCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>aa294df6284c60eb76ba1d7284c1a0a81</anchor>
      <arglist></arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ISessionManager</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a79a6ed949b71b48c1f89a3b7cf79559a</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>complete_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>abfa395fc20764e3d7b779c50f91d8cf3</anchor>
      <arglist>(const std::string &amp;session_id, bool success)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a61fdc7e386707fc782501443c1a68055</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; std::string &gt;</type>
      <name>create_session</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a5f9876f6f50f09ea7cad8d630cb88d7c</anchor>
      <arglist>(const VehicleProfile &amp;profile)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>destroy_session</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a3223e09a3a44e7a5dbc37c8b97a1c15e</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>ac8a439bc77a1046bdd8b10fdde407d2c</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; Capabilities &gt;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a13f7b4d4b8cb7d124d97bf70fc09af15</anchor>
      <arglist>(const std::string &amp;session_id) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; SessionState &gt;</type>
      <name>get_session_state</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a2dd5306d12cc3a3a9c4fa7d90609c0ff</anchor>
      <arglist>(const std::string &amp;session_id) const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>reconnect</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a4057fe3ffd50dad430b2009eb8dc2708</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_state_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>adbc21482e76c41b8fec236fc1cfd31a6</anchor>
      <arglist>(SessionStateCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>set_auth_manager_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a6818f08e27b39007200dd71ff1e3137b</anchor>
      <arglist>(std::function&lt; IAuthenticationManager *()&gt; provider)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>set_connection_manager_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a3e49ac6f0cc2cad26c608bb4950c934b</anchor>
      <arglist>(std::function&lt; IConnectionManager *()&gt; provider)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>start_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>a95898153ef8547a5d708ea3f723520bd</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>start_projection</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>ad640306cfd89bc2c0905f62d1e59a7b8</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>stop_projection</name>
      <anchorfile>classphone__projection_1_1core_1_1ISessionManager.html</anchorfile>
      <anchor>ac91c47b56fa851e7bd031d7eb1a1b967</anchor>
      <arglist>(const std::string &amp;session_id)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ITimedOperation</name>
    <filename>classphone__projection_1_1core_1_1ITimedOperation.html</filename>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ITimedOperation</name>
      <anchorfile>classphone__projection_1_1core_1_1ITimedOperation.html</anchorfile>
      <anchor>a872139cfa4cae32049578047de16f39d</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>add_context</name>
      <anchorfile>classphone__projection_1_1core_1_1ITimedOperation.html</anchorfile>
      <anchor>a71c45ca2e14cf164b17d58aacd90d24d</anchor>
      <arglist>(const std::string &amp;key, const nlohmann::json &amp;value)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>complete</name>
      <anchorfile>classphone__projection_1_1core_1_1ITimedOperation.html</anchorfile>
      <anchor>af75a03a3fb56345e1471742969685aa4</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>fail</name>
      <anchorfile>classphone__projection_1_1core_1_1ITimedOperation.html</anchorfile>
      <anchor>a16d865872572cd0b3b890d70bc35ea32</anchor>
      <arglist>(const std::string &amp;error_message)=0</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::IUiRenderer</name>
    <filename>classphone__projection_1_1core_1_1IUiRenderer.html</filename>
    <member kind="typedef">
      <type>std::function&lt; void(TemplateType, const std::string &amp;)&gt;</type>
      <name>TemplateCallback</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>ac1e40bf939693e2cc9ac2a1b78cbe255</anchor>
      <arglist></arglist>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>TemplateType</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>ae9d0a9fbf2e3e7fb7b1d0d10626a6631</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631aa6f1df220d1f4dcc959e1e4674021d30">NavigationTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a106841b8678e8e3e2858d7097c61428f">MediaTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a6bd8c53af5216a1824fc9a64aeb71b68">MessageTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631aa6d304170c44b86c19a2406e654ed3c7">SignInTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631ae64b4b11571d7ad481665b3357d2987d">LongMessageTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a0a9666e857fedf85312e44b81fc3ad74">ListTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a316587a5f8a5abbd544488d5bbdb716c">GridTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a97337b565dc474c1ff26535156852d77">PaneTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a98f6743c7544f1a0353f675642a01f03">SearchTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1core_1_1IUiRenderer.html" anchor="ae9d0a9fbf2e3e7fb7b1d0d10626a6631a90589c47f06eb971d548591f23c285af">Custom</enumvalue>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~IUiRenderer</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>ac797bda38ed77764cfcaff22d7e85688</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual std::pair&lt; uint32_t, uint32_t &gt;</type>
      <name>get_surface_size</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>a96ab190da7ac97b028248490a71310b4</anchor>
      <arglist>() const =0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>invalidate</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>ae9535497006fd7e6209290b644bf9cc8</anchor>
      <arglist>()=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>aebfbcf44a3a1532f0f708edeaed04b7b</anchor>
      <arglist>(TemplateCallback callback)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>ad5cf5e6ff3bc7349e84f26f8b1f37863</anchor>
      <arglist>(TemplateType type, const std::string &amp;json_payload)=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>set_surface_size</name>
      <anchorfile>classphone__projection_1_1core_1_1IUiRenderer.html</anchorfile>
      <anchor>a4042a8d743be5a01f0186ef85732ba2f</anchor>
      <arglist>(uint32_t width, uint32_t height)=0</arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::KeyEvent</name>
    <filename>structphone__projection_1_1core_1_1KeyEvent.html</filename>
    <base>phone_projection::core::Event</base>
    <member kind="enumeration">
      <type></type>
      <name>Action</name>
      <anchorfile>structphone__projection_1_1core_1_1KeyEvent.html</anchorfile>
      <anchor>a95e5e4b1d0059ba056375d2f8aefa064</anchor>
      <arglist></arglist>
      <enumvalue file="structphone__projection_1_1core_1_1KeyEvent.html" anchor="a95e5e4b1d0059ba056375d2f8aefa064a0610123bdd4ffc191a3ea05a847e1307">Press</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1KeyEvent.html" anchor="a95e5e4b1d0059ba056375d2f8aefa064ab8e7b465df7c5979dc731d06e84ce2cf">Release</enumvalue>
    </member>
    <member kind="function">
      <type></type>
      <name>KeyEvent</name>
      <anchorfile>structphone__projection_1_1core_1_1KeyEvent.html</anchorfile>
      <anchor>ac0e5e9069b0ea7791b5be8ddb0ffb2e5</anchor>
      <arglist>(Action a, uint32_t code, const std::string &amp;sid=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_details</name>
      <anchorfile>structphone__projection_1_1core_1_1KeyEvent.html</anchorfile>
      <anchor>a8e1ff92cf55bd611023714f8becdc356</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="variable">
      <type>Action</type>
      <name>action</name>
      <anchorfile>structphone__projection_1_1core_1_1KeyEvent.html</anchorfile>
      <anchor>a08c0db470c62480840a631186db20e73</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>uint32_t</type>
      <name>key_code</name>
      <anchorfile>structphone__projection_1_1core_1_1KeyEvent.html</anchorfile>
      <anchor>a2772113cde284e34d8f20b230ce00a0e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>uint32_t</type>
      <name>modifiers</name>
      <anchorfile>structphone__projection_1_1core_1_1KeyEvent.html</anchorfile>
      <anchor>a58604decf7a7c37c89fbed18bcffcbc0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::LifecycleManagerImpl</name>
    <filename>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</filename>
    <base>phone_projection::core::ILifecycleManager</base>
    <member kind="function">
      <type></type>
      <name>LifecycleManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a5647fad476037360649862a7fe0a683d</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~LifecycleManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a0f9e241bd6b618524846a08f28ee0bee</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>std::optional&lt; std::string &gt;</type>
      <name>get_active_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>aee5077ab9a506960197c4a6a286edc99</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::IPlatformAdapter *</type>
      <name>get_active_adapter_instance</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>ab20280c7d23f48cdb0163cf0e2decf25</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::ICapabilityProvider *</type>
      <name>get_capability_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a90dccefc9e4c112e40a3892fd7abeb75</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IConnectionManager *</type>
      <name>get_connection_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>af13bc36e96edbbc32a55b9e1fca43462</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IInputHandler *</type>
      <name>get_input_handler</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>ada53841cc971b95aef43b7ad4902c0b0</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; std::string &gt;</type>
      <name>get_loaded_adapters</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a5f0ea141a65e15ebba8ca856a8d8fa02</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::IResourceManager *</type>
      <name>get_resource_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a30e327e125ec8ad50e47ddbf17650c55</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IUiRenderer *</type>
      <name>get_ui_renderer</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>acd890f26b22dcf2e189bb022100ebee6</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a24649ca34bb281d63ded7cefa636e4ff</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_initialized</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>aa7b42eae8700e3a72626803b508f9c77</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>load_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a2566f1b3cc98fb6dcb8ee1caee506e5b</anchor>
      <arglist>(const std::string &amp;adapter_name) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>set_active_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a85372eba1f220618700021f8c82a2349</anchor>
      <arglist>(const std::string &amp;adapter_name) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a9bf46af9567d009165796c033d1ceb60</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>unload_adapter</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a3bbaabe54efa03df75d38cd46a423dc2</anchor>
      <arglist>(const std::string &amp;adapter_name) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::optional&lt; std::string &gt;</type>
      <name>active_adapter_</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a86402770f979915e9e1fc68f66bb4828</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>initialized_</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a39fbcfa0f7800495de079ed3625a7d10</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; std::string, std::unique_ptr&lt; core::IPlatformAdapter &gt; &gt;</type>
      <name>loaded_adapters_</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a9093499f512a984c2e2a3e06685e533c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1LifecycleManagerImpl.html</anchorfile>
      <anchor>a0b6c749b405ad4a597d9aa888bd02756</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::LogEntry</name>
    <filename>structphone__projection_1_1core_1_1LogEntry.html</filename>
    <member kind="function">
      <type>nlohmann::json</type>
      <name>to_json</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a754ef526fa08d07b2f30123a1400a007</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function" static="yes">
      <type>static std::string</type>
      <name>level_to_string</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>ab9478619470596848b97e56cb81d6246</anchor>
      <arglist>(common::LogLevel level)</arglist>
    </member>
    <member kind="function" static="yes">
      <type>static std::string</type>
      <name>timestamp_to_iso8601</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a9c6b3872daca075ffe83c1ae271cf283</anchor>
      <arglist>(std::chrono::system_clock::time_point tp)</arglist>
    </member>
    <member kind="variable">
      <type>nlohmann::json</type>
      <name>context</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>ad528f08a5635cc08e3198f830053d9c9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>file</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a630652c545fb3b815650d6137c5d763d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>function</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>aafce4fd279befba5a0b296c29a9f6a27</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>common::LogLevel</type>
      <name>level</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a10d580d9b35c459b212ab966fdc1a334</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>int</type>
      <name>line</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>ad073d1b57d0238d1e0710f326678aec7</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>message</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a6f561da265eae2b367a41628427aff10</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>module</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a40ca3515aaf38fad45cf8bbe24189ad5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a5934551bf8f9476cf7a9b0c6904f40e6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>thread_id</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a43dce44ec381430096ceee835306ca24</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::system_clock::time_point</type>
      <name>timestamp</name>
      <anchorfile>structphone__projection_1_1core_1_1LogEntry.html</anchorfile>
      <anchor>a27c7d1681b30ff8eb57dbcb1866e09a2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::LoggingDiagnosticsManagerImpl</name>
    <filename>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</filename>
    <base>phone_projection::core::ILoggingDiagnosticsManager</base>
    <class kind="struct">phone_projection::core::LoggingDiagnosticsManagerImpl::LogQueueItem</class>
    <member kind="function">
      <type></type>
      <name>LoggingDiagnosticsManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a9f53fad5a1bdad40577287534c0a6058</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~LoggingDiagnosticsManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>ad1693933cc23ae4fe0b8b9a7c0599777</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>clear</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a52d04f295d3523bab076a5fb3259673a</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>export_diagnostics</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>abcf11419879964dbb2842b1632479dfe</anchor>
      <arglist>(const std::string &amp;file_path, const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>export_performance_metrics</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>aacb81894e6e6770150d60360a18cf672</anchor>
      <arglist>(const std::string &amp;file_path) override</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_log_file_path</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>aae7a3fb1afb0195871a60f4b8493edd4</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>common::LogLevel</type>
      <name>get_module_level</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a32a6911d1132759fdd883c7f2ae023b0</anchor>
      <arglist>(const std::string &amp;module) const override</arglist>
    </member>
    <member kind="function">
      <type>PerformanceMetrics</type>
      <name>get_performance_metrics</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a365d893b6d51de6f1fe54d7f36aa1dc4</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; DiagnosticEvent &gt;</type>
      <name>get_recent_diagnostics</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a6d6466c9182dbfe5a7e96e71950761a0</anchor>
      <arglist>(size_t count, const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; LogEntry &gt;</type>
      <name>get_recent_logs</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a2b1cbd9469bc476fc25bfab64d301598</anchor>
      <arglist>(size_t count, const std::string &amp;module, common::LogLevel min_level) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>adbd355ec6959b2010214bf50e471570f</anchor>
      <arglist>(const LogRotationConfig &amp;config) override</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_initialized</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>ac1650ca050c225192cbe4ce386b06d4d</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>log</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>ae6ca71a933010bb6fb9eb52c233dd6ca</anchor>
      <arglist>(const LogEntry &amp;entry) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>record_diagnostic</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a8a1972cb6cda6ce382a70298748300e0</anchor>
      <arglist>(const DiagnosticEvent &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>record_performance_metric</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>acbac56d4deb5e202147049ee9a940d2c</anchor>
      <arglist>(const std::string &amp;component, const std::string &amp;metric_name, double value, const std::string &amp;unit) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_diagnostic_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a7001ef3b5a769c397f1e2871495ff68c</anchor>
      <arglist>(DiagnosticCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_module_level</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a552460167f6dc33366ea5bb400c7e9d9</anchor>
      <arglist>(const std::string &amp;module, common::LogLevel level) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>ad77b709f6c9087fd1def01a6894ccca3</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; ITimedOperation &gt;</type>
      <name>start_timed_operation</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a4db6f9e77237e2809c1061f7965c426c</anchor>
      <arglist>(const std::string &amp;component, const std::string &amp;operation_name) override</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>close_log_file</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>af9a8ff5e63b6bd0f9224dbb5734ca0e0</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>std::string</type>
      <name>format_log_entry</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a446168446614c72c80802a59e96817ed</anchor>
      <arglist>(const LogEntry &amp;entry)</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>open_log_file</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a420a9c8ff5ec1a0986cf86fac5ad2c00</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>rotate_log_file</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a00cd94cf64e687ba4c8cdb10f3fce42d</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>start_metrics_collection</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a41b7b5a51c91a725b2afcabcc887021e</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>worker_loop</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>aead396ca718d9348054f28ba8d7ff1c1</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::condition_variable</type>
      <name>cv_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a340e34947c5188334281097f94933da8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::vector&lt; DiagnosticCallback &gt;</type>
      <name>diagnostic_callbacks_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a3990696bc9a7a8eca1609f51a8c85c5b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::deque&lt; DiagnosticEvent &gt;</type>
      <name>diagnostics_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a4203e06bbc580eeeafddc572e852e9bc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>common::LogLevel</type>
      <name>global_level_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>ac51cd5dcc4544415781f9497d15af76c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>initialized_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>aea2cb8f6f5a71f6be39d2c3cf00a4c10</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::ofstream</type>
      <name>log_file_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a4c8c848a6d676ac0455ed4dd414ce643</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>log_file_path_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>adab94dca5037753f28be215c18d13637</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::queue&lt; LogQueueItem &gt;</type>
      <name>log_queue_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a23d8fcd5079c80c265be527ad056f9a6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>size_t</type>
      <name>max_diagnostics_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a3d4df70eaa304ce752e3ba67e0d3320e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>PerformanceMetrics</type>
      <name>metrics_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>ae1bde53ce5386b99e29ea0ec93482b15</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::thread</type>
      <name>metrics_thread_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a0fd4ea24ed8d0bbd11e277cde400f7f3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::map&lt; std::string, common::LogLevel &gt;</type>
      <name>module_levels_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a28ffef1d44fe81123216de7f9827026c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a8626e1a8e2e2d79784c4d5752eb6d223</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>LogRotationConfig</type>
      <name>rotation_config_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a925f6c06ce4d8d18202b88c3a67d32e1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>stop_metrics_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a316838a0439da017b12d171cb846ce10</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>stop_worker_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a37b6ab339b8cf88c5d6a3069d58bf793</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::thread</type>
      <name>worker_thread_</name>
      <anchorfile>classphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl.html</anchorfile>
      <anchor>a93331340a24f08e97341d205afe3a161</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::LoggingDiagnosticsManagerImpl::LogQueueItem</name>
    <filename>structphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl_1_1LogQueueItem.html</filename>
    <member kind="variable">
      <type>LogEntry</type>
      <name>entry</name>
      <anchorfile>structphone__projection_1_1core_1_1LoggingDiagnosticsManagerImpl_1_1LogQueueItem.html</anchorfile>
      <anchor>a015d38b3ee9b82f336b2975007a3e974</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::LogRotationConfig</name>
    <filename>structphone__projection_1_1core_1_1LogRotationConfig.html</filename>
    <member kind="variable">
      <type>bool</type>
      <name>enable_rotation</name>
      <anchorfile>structphone__projection_1_1core_1_1LogRotationConfig.html</anchorfile>
      <anchor>a2696a73818988411a58000fc8095b7fd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>log_directory</name>
      <anchorfile>structphone__projection_1_1core_1_1LogRotationConfig.html</anchorfile>
      <anchor>a3b1515bfa55441f69ce19c79b69ed627</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>max_file_size_mb</name>
      <anchorfile>structphone__projection_1_1core_1_1LogRotationConfig.html</anchorfile>
      <anchor>aea843355b67957c3a39c486551c03429</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>max_files</name>
      <anchorfile>structphone__projection_1_1core_1_1LogRotationConfig.html</anchorfile>
      <anchor>abe302b6f47bae327fd6d88704f19eea8</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::PerformanceMetrics</name>
    <filename>structphone__projection_1_1core_1_1PerformanceMetrics.html</filename>
    <member kind="function">
      <type>nlohmann::json</type>
      <name>to_json</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>acd7af37a24dc9da77915998d022a0865</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>active_sessions</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>a8ad8a9c68528ffbf0d21233a1cb06294</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>double</type>
      <name>avg_event_latency_us</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>ac410e153a6d12073352a7fbb1bc38192</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::map&lt; std::string, size_t &gt;</type>
      <name>events_by_type</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>a4c53621a79b05dfe184d38587cf6486a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>events_per_second</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>a814db64a1200c82844d00e1c31d30008</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::map&lt; std::string, double &gt;</type>
      <name>latency_by_component</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>aa728fe21833adaa98951829e423bb76d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>memory_usage_bytes</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>ae6fb7fc9985cbb89b531a92bad62fa4b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>queue_depth</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>a77e29bb5b57c33ecd5c9152aa21849cd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::chrono::system_clock::time_point</type>
      <name>timestamp</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>aa3aa5acabcf382622eb2e05fd247d353</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>size_t</type>
      <name>total_events_processed</name>
      <anchorfile>structphone__projection_1_1core_1_1PerformanceMetrics.html</anchorfile>
      <anchor>a0fe61bbe948d7dec0b95ba1a8e440274</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::ProjectionMiddlewareImpl</name>
    <filename>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</filename>
    <base>phone_projection::core::IProjectionMiddleware</base>
    <member kind="function">
      <type></type>
      <name>ProjectionMiddlewareImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a57eee340a55c077c54cbe68009cf86b8</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~ProjectionMiddlewareImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>ab91f0c1f4a1567a4e6f464a2ca52cf1f</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>IAuthenticationManager *</type>
      <name>auth_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>ae05e6814a35c73b04230a3b9dc998153</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>IConfigurationManager *</type>
      <name>config_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>af706f0c1a7ae78de137afde34fbe026b</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; std::string &gt;</type>
      <name>create_and_connect_session</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a4d856456f397e73f5b236f73fb200a4d</anchor>
      <arglist>(const VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>IErrorHandler *</type>
      <name>error_handler</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>acfb6f946265952210d595b5074067a84</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>IEventRouter *</type>
      <name>event_router</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>af7debd677c6a2398d037d92fa853139f</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_version</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a3986c2a4f179dc25c9bf6283da66d57a</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>ILifecycleManager *</type>
      <name>lifecycle_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a1921596a229f3602ee63d02fdf1a6d4e</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>release_resource</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a93e5d3bf206848961b5b5f3593b438b7</anchor>
      <arglist>(const std::string &amp;token) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>ad0a20385c285b3aaae3920f9bcf9c358</anchor>
      <arglist>(IUiRenderer::TemplateType type, const std::string &amp;json_payload) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; IResourceManager::ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a190b48a55a60441a6f4312e4d9bf626c</anchor>
      <arglist>(IResourceManager::ResourceType type, const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>ISessionManager *</type>
      <name>session_manager</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>adc017b8c101e581303aa77c9ddbb72e0</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>simulate_auth_failure</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a89bed8932b3f63ba528a70fb5fc272f9</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>simulate_connection_failure</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a49e6db1a59b4b1b8bdc773b1d3b6e0e2</anchor>
      <arglist>(ErrorCode error) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>simulate_input_event</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a053c161269f9bbf82bd6f55a392d1a6f</anchor>
      <arglist>(const std::string &amp;session_id, const Event &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>simulate_link_loss</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>ab507de5329e9ba6e17f4cd26afb1f6e0</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>setup_auth_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>aa5becbf5abaabf33cef5ccda878085a5</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>setup_auth_manager_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>ab837dca8be1159e0e97326d4c37d847e</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>setup_callbacks</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>aa9a12b69aa955cb8fbe499025824ff52</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>setup_connection_manager_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>ada01842a03771c154bdd61bb6e4a50f3</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IAuthenticationManager &gt;</type>
      <name>auth_manager_</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a15e7657c86080dfafa9295b7480564b6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IConfigurationManager &gt;</type>
      <name>config_manager_</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a7dc272ef42800c1bdf025728640352bc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IErrorHandler &gt;</type>
      <name>error_handler_</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a09947ef3e79e60385d0ae34edd5cf8cf</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IEventRouter &gt;</type>
      <name>event_router_</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a4d909ba29f2db976db3e37f9f2e17bf3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; ILifecycleManager &gt;</type>
      <name>lifecycle_manager_</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a72cd93921a2e0cfa5eecd594d24fb212</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; ISessionManager &gt;</type>
      <name>session_manager_</name>
      <anchorfile>classphone__projection_1_1core_1_1ProjectionMiddlewareImpl.html</anchorfile>
      <anchor>a6815a95b37f59c6cffd079a154ed8d67</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::Result</name>
    <filename>classphone__projection_1_1core_1_1Result.html</filename>
    <templarg>typename T</templarg>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const T &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(T &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>const T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>T</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1core_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::Result&lt; void &gt;</name>
    <filename>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</filename>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>abbb6bcba04fee92a670412e67f889dcc</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const void &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const void &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const void &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>ad14e31609a08b6a89a9b0092bc00525e</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(void &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(void &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(void &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>a6b67dee1873b043ba3627340a45420dc</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>a1798b5e7deb8a1f7648dd08b46801bef</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>aa83ff836c6235e4cc931e643d68cc6b9</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>void &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>ab89f4bb8c639df7d41085cb92cadff1a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>const void &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>const void &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>const void &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>afd1b89f62d18c85756b6722230ccfbb7</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1core_1_1Result_3_01void_01_4.html</anchorfile>
      <anchor>a53ad216e71b738750d819e3fd1a4a5d3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>void</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1android__auto_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>void</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1carplay_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>void</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::RotaryEvent</name>
    <filename>structphone__projection_1_1core_1_1RotaryEvent.html</filename>
    <base>phone_projection::core::Event</base>
    <member kind="enumeration">
      <type></type>
      <name>Action</name>
      <anchorfile>structphone__projection_1_1core_1_1RotaryEvent.html</anchorfile>
      <anchor>aacac81f6914c8f8ad57bc9e5d45db561</anchor>
      <arglist></arglist>
      <enumvalue file="structphone__projection_1_1core_1_1RotaryEvent.html" anchor="aacac81f6914c8f8ad57bc9e5d45db561aba360a794737bcc8657a5b6e870d7ba8">Clockwise</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1RotaryEvent.html" anchor="aacac81f6914c8f8ad57bc9e5d45db561a8f23635f9ec49db2161fc5cddf033a79">CounterClockwise</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1RotaryEvent.html" anchor="aacac81f6914c8f8ad57bc9e5d45db561a0610123bdd4ffc191a3ea05a847e1307">Press</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1RotaryEvent.html" anchor="aacac81f6914c8f8ad57bc9e5d45db561ab8e7b465df7c5979dc731d06e84ce2cf">Release</enumvalue>
    </member>
    <member kind="function">
      <type></type>
      <name>RotaryEvent</name>
      <anchorfile>structphone__projection_1_1core_1_1RotaryEvent.html</anchorfile>
      <anchor>a271dbaf982b719bf54f2ce13dd5a1d06</anchor>
      <arglist>(Action a, int32_t s=1, const std::string &amp;sid=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_details</name>
      <anchorfile>structphone__projection_1_1core_1_1RotaryEvent.html</anchorfile>
      <anchor>af41527e534ce83ed9e58474614f0370b</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="variable">
      <type>Action</type>
      <name>action</name>
      <anchorfile>structphone__projection_1_1core_1_1RotaryEvent.html</anchorfile>
      <anchor>a63398efd4f6a252db9840e4467f4a43b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>int32_t</type>
      <name>steps</name>
      <anchorfile>structphone__projection_1_1core_1_1RotaryEvent.html</anchorfile>
      <anchor>a7faf7959d9d289787feff3bc51f2d43b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::SessionManagerImpl</name>
    <filename>classphone__projection_1_1core_1_1SessionManagerImpl.html</filename>
    <base>phone_projection::core::ISessionManager</base>
    <class kind="struct">phone_projection::core::SessionManagerImpl::SessionInfo</class>
    <member kind="function">
      <type></type>
      <name>SessionManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a30d957919b5bb020b89432e781155183</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SessionManagerImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>ab10baf51a15e43a1a77c2eea5309e7df</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>complete_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a5adad8a604a5555b547585096236203a</anchor>
      <arglist>(const std::string &amp;session_id, bool success) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a9be4028ff3f0af63fe074ef334303b18</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; std::string &gt;</type>
      <name>create_session</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a68b77d2bcc2e0695b36d650c1ac313c9</anchor>
      <arglist>(const VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>destroy_session</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>ae935605f286502881481d71ecd1cf36e</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a3883ce421697ff056f5e44e19a7791b6</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; Capabilities &gt;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>ade94b1e7a766317b7a165a2dfa2c9b3b</anchor>
      <arglist>(const std::string &amp;session_id) const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; SessionState &gt;</type>
      <name>get_session_state</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a99025454b1c8aa8f261590742408c2db</anchor>
      <arglist>(const std::string &amp;session_id) const override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>reconnect</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a3289838ad5c6e58d99014e230ee1b284</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_state_callback</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a4fcc9e40d24e517e9e3573130716c34b</anchor>
      <arglist>(SessionStateCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_auth_manager_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>af90eb600ca341114c2d9918e057c141d</anchor>
      <arglist>(std::function&lt; core::IAuthenticationManager *()&gt; provider)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_connection_manager_provider</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>acc8d0656a2d04748af7d7f5d1e8b7dc1</anchor>
      <arglist>(std::function&lt; core::IConnectionManager *()&gt; provider)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_session_authenticated</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a0316f01ed0183b9f49bafc3387ec41d2</anchor>
      <arglist>(const std::string &amp;session_id, bool success)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_session_connected</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a765d1715ce5c9e36043aadba0e26258e</anchor>
      <arglist>(const std::string &amp;session_id, const Capabilities &amp;negotiated_caps)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_session_disconnected</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a34eb410bc34f9b57d195fe765f191384</anchor>
      <arglist>(const std::string &amp;session_id)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_session_error</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a8e3b335e496b9d8c623aed9054c408ae</anchor>
      <arglist>(const std::string &amp;session_id, ErrorCode error)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_session_projecting</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a28a370778d1b8817a904bdb2d1e606cc</anchor>
      <arglist>(const std::string &amp;session_id, bool projecting)</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>start_authentication</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>aaba86c6f07e709001e127deea6d6b4a8</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>start_projection</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a5c0178129aa3e18b11607c7381746eb7</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>stop_projection</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a2470635ee909f1ad5652d30d37e5ecf0</anchor>
      <arglist>(const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function" protection="private">
      <type>void</type>
      <name>notify_state_change</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a240ea7b223e349b33282d8d6b15e0b00</anchor>
      <arglist>(const std::string &amp;session_id, SessionState old_state, SessionState new_state)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::function&lt; core::IAuthenticationManager *()&gt;</type>
      <name>auth_manager_provider_</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a603de9a945e42b269d0ac46a4b61af06</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::function&lt; core::IConnectionManager *()&gt;</type>
      <name>connection_manager_provider_</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a30d649a28357545b142fde64f28c5f6e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>ae032943b5cb881f6ef2764d6d1f4edad</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; std::string, SessionInfo &gt;</type>
      <name>sessions_</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>a76fb0480e77bf16966d414f3c97589ea</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>SessionStateCallback</type>
      <name>state_callback_</name>
      <anchorfile>classphone__projection_1_1core_1_1SessionManagerImpl.html</anchorfile>
      <anchor>ac6411c77042b7e41a929af3c2970f39f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::SessionManagerImpl::SessionInfo</name>
    <filename>structphone__projection_1_1core_1_1SessionManagerImpl_1_1SessionInfo.html</filename>
    <member kind="variable">
      <type>Capabilities</type>
      <name>capabilities</name>
      <anchorfile>structphone__projection_1_1core_1_1SessionManagerImpl_1_1SessionInfo.html</anchorfile>
      <anchor>ad9497449a861bdbad83c24748f89d85a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>VehicleProfile</type>
      <name>profile</name>
      <anchorfile>structphone__projection_1_1core_1_1SessionManagerImpl_1_1SessionInfo.html</anchorfile>
      <anchor>a2792a7882f58634461241e5b20034a5b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>SessionState</type>
      <name>state</name>
      <anchorfile>structphone__projection_1_1core_1_1SessionManagerImpl_1_1SessionInfo.html</anchorfile>
      <anchor>aebcc635af2ff797eee4c8ba7d2b48b03</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::SubscriptionEntry</name>
    <filename>structphone__projection_1_1core_1_1SubscriptionEntry.html</filename>
    <member kind="variable">
      <type>EventHandler</type>
      <name>handler</name>
      <anchorfile>structphone__projection_1_1core_1_1SubscriptionEntry.html</anchorfile>
      <anchor>ac13073ce236e4af10b15e03d499cfe9b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>EventType</type>
      <name>type</name>
      <anchorfile>structphone__projection_1_1core_1_1SubscriptionEntry.html</anchorfile>
      <anchor>acd08d57731f56972b92f95b02cdb3e04</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::core::TimedOperationImpl</name>
    <filename>classphone__projection_1_1core_1_1TimedOperationImpl.html</filename>
    <base>phone_projection::core::ITimedOperation</base>
    <member kind="function">
      <type></type>
      <name>TimedOperationImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a66326c3bdcca81882d6e6864102de209</anchor>
      <arglist>(ILoggingDiagnosticsManager *manager, const std::string &amp;component, const std::string &amp;operation_name)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~TimedOperationImpl</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a08ebee55b01551eac0699f3a649bfae3</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>add_context</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>ab8c728dbc9dc9cda8a5cd4c2acbd1d80</anchor>
      <arglist>(const std::string &amp;key, const nlohmann::json &amp;value) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>complete</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a968e29865334a1e4f794a9c801fb05b5</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>fail</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>aa502a4ba738939cd79d621646e4e962a</anchor>
      <arglist>(const std::string &amp;error_message) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>completed_</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a5717e41c63af985b84e1ff0b635e00fd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>component_</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a29740105af666437b23a72134eb0dbce</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>nlohmann::json</type>
      <name>context_</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a8f64204cc6f28209c43132d410010266</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ILoggingDiagnosticsManager *</type>
      <name>manager_</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a0a15ffb5d14f9682c4dd3784dcdc7018</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>operation_name_</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a681bbeea10d494e8822bd19c6cd10a5a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::chrono::high_resolution_clock::time_point</type>
      <name>start_time_</name>
      <anchorfile>classphone__projection_1_1core_1_1TimedOperationImpl.html</anchorfile>
      <anchor>a9f6215ffd859910515f00a97300723d4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::TouchEvent</name>
    <filename>structphone__projection_1_1core_1_1TouchEvent.html</filename>
    <base>phone_projection::core::Event</base>
    <member kind="enumeration">
      <type></type>
      <name>Action</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>a241485a0ac97f3fd2fd2b0613ac673de</anchor>
      <arglist></arglist>
      <enumvalue file="structphone__projection_1_1core_1_1TouchEvent.html" anchor="a241485a0ac97f3fd2fd2b0613ac673dea08a38277b0309070706f6652eeae9a53">Down</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1TouchEvent.html" anchor="a241485a0ac97f3fd2fd2b0613ac673dea258f49887ef8d14ac268c92b02503aaa">Up</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1TouchEvent.html" anchor="a241485a0ac97f3fd2fd2b0613ac673dea6bc362dbf494c61ea117fe3c71ca48a5">Move</enumvalue>
      <enumvalue file="structphone__projection_1_1core_1_1TouchEvent.html" anchor="a241485a0ac97f3fd2fd2b0613ac673deaea4788705e6873b424c65e91c2846b19">Cancel</enumvalue>
    </member>
    <member kind="function">
      <type></type>
      <name>TouchEvent</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>ad1e744f62efe619de0b65f225acb9f06</anchor>
      <arglist>(Action a, float x_, float y_, const std::string &amp;sid=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_details</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>ab1b6a0103995f0a4bf8c6e709c17ec7b</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="variable">
      <type>Action</type>
      <name>action</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>a78486e2444136fe7d0b1d8cd8c5d3905</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>uint32_t</type>
      <name>pointer_id</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>a2fc3fc5b6fff7913c7ad730e9b707d32</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>float</type>
      <name>pressure</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>a4bfca717b8a606aa23652a4dbfbef2b4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>float</type>
      <name>x</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>aa8702635198f4e37ce4f36a503fd2b48</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>float</type>
      <name>y</name>
      <anchorfile>structphone__projection_1_1core_1_1TouchEvent.html</anchorfile>
      <anchor>a8c6afd2b83442e9a11c2671d52d7801f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::VehicleProfile</name>
    <filename>structphone__projection_1_1core_1_1VehicleProfile.html</filename>
    <member kind="variable">
      <type>Capabilities</type>
      <name>capabilities</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>ab07370087405128f4abb51222400b002</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>head_unit_firmware</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>ad089fbab4a63018edb8f8f48e52905ed</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>head_unit_model</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>ac1a5f39636cdac5b0f31ad249e1bf2c6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>is_right_hand_drive</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a41fb832439e0c5c3b06c5e4a6e553a6a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>make</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a843f6a565976d43bf4ce9e5f04aceb95</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>model</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a6f9f78d8b8ea3938e7285f1c38dfa190</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>float</type>
      <name>pixel_density</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a08d04adfbc6b8b0209970891a96ef9f6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>preferred_transport</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a1a83ec716e3f290ab25bfab6ff507220</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>uint32_t</type>
      <name>screen_height</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a4c7fa36deb7a5311aae5e3529b70c6c8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>uint32_t</type>
      <name>screen_width</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>aaf04a1b5a2331f47236044d43662abfe</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>vehicle_id</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a305ba560ed6d82122ef322965df94c54</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>year</name>
      <anchorfile>structphone__projection_1_1core_1_1VehicleProfile.html</anchorfile>
      <anchor>a59d789d95e52ce5a7b67e1c9ab780764</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::core::VoiceEvent</name>
    <filename>structphone__projection_1_1core_1_1VoiceEvent.html</filename>
    <base>phone_projection::core::Event</base>
    <member kind="function">
      <type></type>
      <name>VoiceEvent</name>
      <anchorfile>structphone__projection_1_1core_1_1VoiceEvent.html</anchorfile>
      <anchor>a5aac4dd8c4c17095e94033933dda352d</anchor>
      <arglist>(const std::string &amp;text, float conf, bool final, const std::string &amp;sid=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_details</name>
      <anchorfile>structphone__projection_1_1core_1_1VoiceEvent.html</anchorfile>
      <anchor>a3618cdf884130959f7335261eaf07276</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="variable">
      <type>float</type>
      <name>confidence</name>
      <anchorfile>structphone__projection_1_1core_1_1VoiceEvent.html</anchorfile>
      <anchor>aba2f7450d98ec6e33d7138cc1fd945f7</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>is_final</name>
      <anchorfile>structphone__projection_1_1core_1_1VoiceEvent.html</anchorfile>
      <anchor>a34b84d22de2a6f2b318d1780c4d44358</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>transcript</name>
      <anchorfile>structphone__projection_1_1core_1_1VoiceEvent.html</anchorfile>
      <anchor>a8c6ced8d1ec04b6e11465de415c43978</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::ivi::IVIAdapter</name>
    <filename>classphone__projection_1_1ivi_1_1IVIAdapter.html</filename>
    <base>phone_projection::core::IPlatformAdapter</base>
    <member kind="function">
      <type></type>
      <name>IVIAdapter</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a15f543e62edeb95dfa5435396ca35200</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~IVIAdapter</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a04327975b4cd3b5b34a5e4fe9a3c97e1</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>core::ICapabilityProvider *</type>
      <name>get_capability_provider</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a2ba94df0c13bee1d0f9feb1d34510705</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IConnectionManager *</type>
      <name>get_connection_manager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a60d1408b0f911764e9dc88974e464389</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IInputHandler *</type>
      <name>get_input_handler</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a0567e0d286704d32147fa65d9cd1f05a</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>IVICapabilityProvider *</type>
      <name>get_ivi_capability_provider</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a8a1e192e129bea50f4452cef6d002696</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>IVIConnectionManager *</type>
      <name>get_ivi_connection_manager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>add07afbc6ce79bf3c0ed7f2dbc711274</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>IVIInputHandler *</type>
      <name>get_ivi_input_handler</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a667682a47f5191e90bcf9bd66e819258</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>IVIResourceManager *</type>
      <name>get_ivi_resource_manager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a77fab8e9a6db370ca658d1948b2fbf84</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>IVIUiRenderer *</type>
      <name>get_ivi_ui_renderer</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a3f97dc8d3bb48a96d9da94566592d44d</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>const Metadata &amp;</type>
      <name>get_metadata</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a174b8557f3b912eaeb7c3d2d93dfdb05</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::IResourceManager *</type>
      <name>get_resource_manager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>aa35d9c26723eadb27376ed137109b36c</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IUiRenderer *</type>
      <name>get_ui_renderer</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a2e2530bd5e638f312efbb99862556efd</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a6a44fd4ee4a9cc95509964cdb928b94b</anchor>
      <arglist>(const std::string &amp;config) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a020abcb0b5dfa1daa0a2afc40c08e54f</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_authentication_result</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>adbe205e6bdd3806fb3cc87da8a03bfed</anchor>
      <arglist>(bool success)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_established</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a46e4f3db05120e1ac809a6a4e49bb4b3</anchor>
      <arglist>(const core::Capabilities &amp;caps)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_device_discovered</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>ad51254ccda89826ae7af720809419e1d</anchor>
      <arglist>(const core::VehicleProfile &amp;profile)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_disconnection</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a29eabcb718407bbd1b04d7b7d3dfb26a</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_projection_started</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a48b486e6ee3a31fcf11d3f2935d0571d</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_projection_stopped</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>ab9090dc3b7eef6552a272c654ef5bb4c</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IVICapabilityProvider &gt;</type>
      <name>capability_provider_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>ab64dc0368d1aa1573f610b322cf88be6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IVIConnectionManager &gt;</type>
      <name>connection_manager_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a4e70dde78a4a0352a4d46bb94538f298</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>initialized_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a384d655d1d1f5c7c6c9f171c4d3b6c03</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IVIInputHandler &gt;</type>
      <name>input_handler_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>aaf7870b57abe0b98f83fad3751ed7acd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>Metadata</type>
      <name>metadata_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a7ddaa378eb1babad03244ab70d7623ed</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IVIResourceManager &gt;</type>
      <name>resource_manager_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a3631db389865096c6a734eb9ca8b86df</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; IVIUiRenderer &gt;</type>
      <name>ui_renderer_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIAdapter.html</anchorfile>
      <anchor>a278418751bdfb303ab78e75afd8e9e16</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::ivi::IVICapabilityProvider</name>
    <filename>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</filename>
    <base>phone_projection::core::ICapabilityProvider</base>
    <member kind="function">
      <type></type>
      <name>IVICapabilityProvider</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</anchorfile>
      <anchor>a2bfdb714dbaa18738451b7eaf6c6a41d</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~IVICapabilityProvider</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</anchorfile>
      <anchor>af0bdd5f7df74a8156a9dbb463a8b367e</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>const core::Capabilities &amp;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</anchorfile>
      <anchor>a90d6d1d01c7ebdf612058491af90f475</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; core::Capabilities &gt;</type>
      <name>negotiate_capabilities</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</anchorfile>
      <anchor>a2e3d800cc2d770d19c4668fd1fd7c859</anchor>
      <arglist>(const core::Capabilities &amp;requested) override</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>supports</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</anchorfile>
      <anchor>ab4c8049c80f35ee911e2b7d774e8fdc4</anchor>
      <arglist>(const std::string &amp;capability_name) const override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::Capabilities</type>
      <name>capabilities_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVICapabilityProvider.html</anchorfile>
      <anchor>a1b81053187de3e5232c7c91755c1e8df</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::ivi::IVIConnectionManager</name>
    <filename>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</filename>
    <base>phone_projection::core::IConnectionManager</base>
    <member kind="function">
      <type></type>
      <name>IVIConnectionManager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>aa77572e0b7a42db6a3263b1a7a63dd70</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~IVIConnectionManager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a7ff5f8381146c05cc1e98ea880d6ff9d</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a4cc83acdc12f75405c8b40917345ec4f</anchor>
      <arglist>(const core::VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a4966d8858d42515ecb9697f9f2d83090</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>State</type>
      <name>get_state</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>abf943172c1cbb5e623925fc60c4d6aee</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>ab4245420a8e8ced8b03fce691e16f1d8</anchor>
      <arglist>(ConnectionCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_connection_complete_callback</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>ab0f91b0b13a9ed2611e2e8009030d69e</anchor>
      <arglist>(ConnectionCompleteCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_data_callback</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a70945a2ad5e968189577fa9b5892fce2</anchor>
      <arglist>(DataCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>send_data</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>aa2e4df62d1009c6ac17a112ed1703028</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_failure</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a159c033f483eef89407d09dd5c42f2d6</anchor>
      <arglist>(core::ErrorCode error)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_success</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>ac9b926f375b8ef0a267fcf1d7d4d3c68</anchor>
      <arglist>(const core::Capabilities &amp;caps)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_device_discovered</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>abd5360aae6c6b757b1f025ca43228d2f</anchor>
      <arglist>(const core::VehicleProfile &amp;profile)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_link_loss</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a52903f8800cc221d43e9c2406bb8ddfd</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ConnectionCallback</type>
      <name>connection_callback_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>aeb5f24477e3a2cddf2b6ae63de1e6ce3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ConnectionCompleteCallback</type>
      <name>connection_complete_callback_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a27d654f0d3b2b692d02e9f379cfa3310</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::VehicleProfile</type>
      <name>current_profile_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>ac80a28bb4f74fe7199a7da95969a901d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>DataCallback</type>
      <name>data_callback_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a6d18d47ff78021e6c4375b3a2b6df0bd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>running_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a6303d36d47f504217b939510280e7f97</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::thread</type>
      <name>simulation_thread_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>aa27ba64b3c88fd7c8e0549ad0d8555c6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>State</type>
      <name>state_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIConnectionManager.html</anchorfile>
      <anchor>a59c35fa54b566300f3abbc831291c39b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::ivi::IVIInputHandler</name>
    <filename>classphone__projection_1_1ivi_1_1IVIInputHandler.html</filename>
    <base>phone_projection::core::IInputHandler</base>
    <member kind="function">
      <type></type>
      <name>IVIInputHandler</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a8d161728017839a9547d7b8429f35934</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~IVIInputHandler</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>ad9b69b914a6b618bd632575534b81701</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; InputType &gt;</type>
      <name>get_supported_input_types</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a5cd72fe4edab652ae6d91d518323ce96</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a12451def4fd7d40ee795caf3f20195a1</anchor>
      <arglist>(InputCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>send_input</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a29847db50b6192061e976e74cfa21749</anchor>
      <arglist>(const core::Event &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>set_focus</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a6a3dce90ec1058cda10e6a3c2d6fe5b9</anchor>
      <arglist>(bool focused) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_hardware_key</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>aad291ed3fb8f6ce466e3ba5f025272fe</anchor>
      <arglist>(uint32_t key_code, bool pressed, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_key</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a09b05f93e77a584ed7844f4e31307335</anchor>
      <arglist>(uint32_t key_code, core::KeyEvent::Action action, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_rotary</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a4a25e36f4b0013f633b3a691d669d97f</anchor>
      <arglist>(core::RotaryEvent::Action action, int32_t steps, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_touch</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a038e3c74ccba38e4c1eb4ac7beba9a62</anchor>
      <arglist>(float x, float y, core::TouchEvent::Action action, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_voice</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>ae4b018375f7c7891580f33886c910148</anchor>
      <arglist>(const std::string &amp;transcript, float confidence, bool is_final, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>focused_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>aaa82aa0efce6aead4c8c0826eb6ba165</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>InputCallback</type>
      <name>input_callback_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIInputHandler.html</anchorfile>
      <anchor>a72e55607b682bbae4e75bb5cd8a2a820</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::ivi::IVIResourceManager</name>
    <filename>classphone__projection_1_1ivi_1_1IVIResourceManager.html</filename>
    <base>phone_projection::core::IResourceManager</base>
    <class kind="struct">phone_projection::ivi::IVIResourceManager::ResourceInfo</class>
    <class kind="struct">phone_projection::ivi::IVIResourceManager::ZoneResources</class>
    <member kind="function">
      <type></type>
      <name>IVIResourceManager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>af29832a6661cbf359d8bf0066c8c6476</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~IVIResourceManager</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>a9f064836942ad4833df270a2d418131a</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>ZoneResources</type>
      <name>get_zone_resources</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>a82a9c5733bb0bcd65300e005b1a5ce2d</anchor>
      <arglist>(const std::string &amp;zone_id) const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_resource_available</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>a3415b91f4e00de6459e55cf938a15ee6</anchor>
      <arglist>(ResourceType type) const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>ab02ce396472eaf8d665d08d77341ada2</anchor>
      <arglist>(ResourceCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>release_resource</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>a1c7eb340c7e2bb8a061704b084d473ed</anchor>
      <arglist>(const std::string &amp;token) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>adf07f65d9f50cc99bfd2057e7faf66b0</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::map&lt; std::string, ResourceInfo &gt;</type>
      <name>granted_resources_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>af669dbd21e216a01c65409fecd087b19</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>afe3ac91f0f3e2d835ba47536a4f0223e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ResourceCallback</type>
      <name>resource_callback_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>ab139af7e1cedc7bb45303a260782d3a1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::map&lt; ResourceType, int &gt;</type>
      <name>resource_counts_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIResourceManager.html</anchorfile>
      <anchor>a1c49656e0c291002915d6b6dfd306f8d</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::ivi::IVIResourceManager::ResourceInfo</name>
    <filename>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ResourceInfo.html</filename>
    <member kind="variable">
      <type>std::chrono::steady_clock::time_point</type>
      <name>granted_time</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a7423646d56d2ed9b476ed04e1cfd5787</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a76c1fe3f580d39d46b066fd7329032e4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>token</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a53d3711cbe6f0fcded34582e8619306c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>ResourceType</type>
      <name>type</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a6a3d9a3723a24018a2e3cd45fc3dce48</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>zone_id</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a9597b26c0171bb59c65edccb24f57e33</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::ivi::IVIResourceManager::ZoneResources</name>
    <filename>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ZoneResources.html</filename>
    <member kind="variable">
      <type>bool</type>
      <name>audio_focus</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ZoneResources.html</anchorfile>
      <anchor>a399afa510bc679de3be24fb2a0f81cd1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>input_focus</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ZoneResources.html</anchorfile>
      <anchor>a8100905cac226f115fcc9b6df80dfa19</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>navigation_focus</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ZoneResources.html</anchorfile>
      <anchor>a89a2fbe8944a239c669ded0033035ef1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>bool</type>
      <name>video_surface</name>
      <anchorfile>structphone__projection_1_1ivi_1_1IVIResourceManager_1_1ZoneResources.html</anchorfile>
      <anchor>aeeb97baf3a3af36bf90e188c7c02f916</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::ivi::IVIUiRenderer</name>
    <filename>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</filename>
    <base>phone_projection::core::IUiRenderer</base>
    <member kind="enumeration">
      <type></type>
      <name>IVITemplateType</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a8c43358be92b9efa1db07feaa8064221</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221aa6f1df220d1f4dcc959e1e4674021d30">NavigationTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a106841b8678e8e3e2858d7097c61428f">MediaTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a025b589677367644caae57dcc73dbbc8">PhoneTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221abf224eb5af13093b9ba28b793d946708">ClimateTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a7b5bb38681635de7c1d1478dc5c7984f">SettingsTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a0835abaaf6952fa00aa8a0d5cfa2fb2a">HomeTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221ac29fe09f0daf57745f4e03d6be50f81b">AppLauncherTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221ab1f2b445d327302721d8c09ef5f304eb">SplitScreenTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a6bd8c53af5216a1824fc9a64aeb71b68">MessageTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221aa6d304170c44b86c19a2406e654ed3c7">SignInTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221ae64b4b11571d7ad481665b3357d2987d">LongMessageTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a0a9666e857fedf85312e44b81fc3ad74">ListTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a316587a5f8a5abbd544488d5bbdb716c">GridTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a97337b565dc474c1ff26535156852d77">PaneTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a98f6743c7544f1a0353f675642a01f03">SearchTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1ivi_1_1IVIUiRenderer.html" anchor="a8c43358be92b9efa1db07feaa8064221a90589c47f06eb971d548591f23c285af">Custom</enumvalue>
    </member>
    <member kind="function">
      <type></type>
      <name>IVIUiRenderer</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a445fad05ce50b42cd9e68ffc3fabd360</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~IVIUiRenderer</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a1bfc5ee191504f76dfadccb469292196</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>IVITemplateType</type>
      <name>get_last_ivi_template_type</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a348b2e803440ea12f03e6c588c6df9a4</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_last_template_payload</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>aab4caca23d0a461196260077cb40644f</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::pair&lt; uint32_t, uint32_t &gt;</type>
      <name>get_surface_size</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a6e25c031e0326d3bbc4411bccf13a7e9</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>invalidate</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a11430bdbb86a9924fea57a05eae7c40e</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a995465539a7df6e85062c0ca8758f9ee</anchor>
      <arglist>(TemplateCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a4db2cc4e7f2b7115fd74dab060930304</anchor>
      <arglist>(TemplateType type, const std::string &amp;json_payload) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>render_to_zone</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a6262a6728587c625f27bb91c02fee19e</anchor>
      <arglist>(const std::string &amp;zone_id, TemplateType type, const std::string &amp;json_payload)</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>set_surface_size</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a39dbe3ec443ba9b1ee33b3936d2f5b5b</anchor>
      <arglist>(uint32_t width, uint32_t height) override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>IVITemplateType</type>
      <name>last_ivi_template_type_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>aa37e34e85a5d3a020248e54dc0332c2e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>last_template_payload_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>abcef4dc4d7d7d83da7f4df61c7f658fb</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TemplateType</type>
      <name>last_template_type_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a9f93000150c0dbe393fad8945ee1b238</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>uint32_t</type>
      <name>surface_height_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a21d83aac5c7c827d411543d755045806</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>uint32_t</type>
      <name>surface_width_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a11fa18d953424d048cbd0ea0335ec8be</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TemplateCallback</type>
      <name>template_callback_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a915971324c7eb770aff03c7bfaaecf29</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::map&lt; std::string, std::pair&lt; uint32_t, uint32_t &gt; &gt;</type>
      <name>zone_sizes_</name>
      <anchorfile>classphone__projection_1_1ivi_1_1IVIUiRenderer.html</anchorfile>
      <anchor>a6edf2c52dcc506a765a7c4a8f32279f0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::AdapterFactory</name>
    <filename>classphone__projection_1_1platform_1_1AdapterFactory.html</filename>
    <member kind="typedef">
      <type>std::function&lt; std::unique_ptr&lt; core::IPlatformAdapter &gt;()&gt;</type>
      <name>CreatorFunc</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>a802d9fc987de32e8127a1b5d6121a13b</anchor>
      <arglist></arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; core::IPlatformAdapter &gt;</type>
      <name>create</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>a9b8623965b67d7f62de1cd17c07ad0eb</anchor>
      <arglist>(const std::string &amp;name)</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; std::string &gt;</type>
      <name>get_registered_adapters</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>ac84c73bcd55c802756d68396af12ed89</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_registered</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>a8b8be27af85bb3cf7b138907c9d26c95</anchor>
      <arglist>(const std::string &amp;name) const</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_adapter</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>a97180ab0fd3179767611447db5c0589a</anchor>
      <arglist>(const std::string &amp;name, CreatorFunc creator)</arglist>
    </member>
    <member kind="function" static="yes">
      <type>static AdapterFactory &amp;</type>
      <name>instance</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>ad8478aaaeb1749bb8f6983bf784c6175</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function" protection="private">
      <type></type>
      <name>AdapterFactory</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>a4f85d4ad0cb1cff28efc33dc131e1610</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unordered_map&lt; std::string, CreatorFunc &gt;</type>
      <name>creators_</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterFactory.html</anchorfile>
      <anchor>a03d4781814e6282856dc7ab24a20a9d2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::AdapterRegistrar</name>
    <filename>classphone__projection_1_1platform_1_1AdapterRegistrar.html</filename>
    <templarg>typename AdapterType</templarg>
    <member kind="function">
      <type></type>
      <name>AdapterRegistrar</name>
      <anchorfile>classphone__projection_1_1platform_1_1AdapterRegistrar.html</anchorfile>
      <anchor>a2d4478b57240421d9239376a60901b79</anchor>
      <arglist>(const std::string &amp;name)</arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::CapabilityProviderBase</name>
    <filename>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</filename>
    <base>phone_projection::core::ICapabilityProvider</base>
    <member kind="function">
      <type></type>
      <name>CapabilityProviderBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a981721dc3853dcda3dd5329e36d9ae07</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>CapabilityProviderBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>ae7ddb8dc5d305f12385dbf00a76cdd9e</anchor>
      <arglist>(const CapabilityProviderBase &amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~CapabilityProviderBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a471511facb0499ae5da73df32d8f2e0a</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type>const core::Capabilities &amp;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a3ee09a8bfe3b29cec4cf50215ac3f6d9</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual Result&lt; core::Capabilities &gt;</type>
      <name>negotiate_capabilities</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a69c314f4267cb0aa1add99c596abd4b5</anchor>
      <arglist>(const core::Capabilities &amp;requested) override</arglist>
    </member>
    <member kind="function">
      <type>CapabilityProviderBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a9ea225a8030a83f477263e00396a7e64</anchor>
      <arglist>(const CapabilityProviderBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>set_capabilities</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a56531119f50f6f5b66ba125c6bd9ccd5</anchor>
      <arglist>(const core::Capabilities &amp;caps)</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>supports</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a717700e629e5a733336092ff6ff4fa2f</anchor>
      <arglist>(const std::string &amp;capability_name) const override</arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>core::Capabilities</type>
      <name>capabilities_</name>
      <anchorfile>classphone__projection_1_1platform_1_1CapabilityProviderBase.html</anchorfile>
      <anchor>a1d3b06e0217cbb1fe9aa01c9cb3260ca</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::ConnectionManagerBase</name>
    <filename>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</filename>
    <base>phone_projection::core::IConnectionManager</base>
    <member kind="function">
      <type></type>
      <name>ConnectionManagerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a7eb7a2b3c7d026c6f2de2a76733d9d3f</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>ConnectionManagerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>ad1b0795db573de23e3ba24e74acd44a3</anchor>
      <arglist>(const ConnectionManagerBase &amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ConnectionManagerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a7eef805b79327d0fbbec4b2f766e7c6d</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type>State</type>
      <name>get_state</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>ac72bc0c0ba025bbe8c83cdba3c0440a5</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>notify_data_received</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>adb91ff5bb6c1c22ca58808bdf065b81e</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data)</arglist>
    </member>
    <member kind="function">
      <type>ConnectionManagerBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a0a042ebb0276108b11afeacd9a1d4be8</anchor>
      <arglist>(const ConnectionManagerBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a36420b12c37193cb4f7a2441851d86d5</anchor>
      <arglist>(ConnectionCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_connection_complete_callback</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a3f132489668df9fad5bfe18c3899b5f0</anchor>
      <arglist>(ConnectionCompleteCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_data_callback</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a310e96ead9a4ff8d38f36bf043a1b938</anchor>
      <arglist>(DataCallback callback) override</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>send_data</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>adf9b1f04b54ac76fe4240a20da1dcd94</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data) override=0</arglist>
    </member>
    <member kind="function" protection="protected">
      <type>void</type>
      <name>notify_connection_complete</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>ae084240504f226365e528157adad6997</anchor>
      <arglist>(const core::Capabilities &amp;caps)</arglist>
    </member>
    <member kind="function" protection="protected">
      <type>void</type>
      <name>set_state</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a222567cbc4d57c07de4720d812ffe67f</anchor>
      <arglist>(State new_state, std::optional&lt; core::ErrorCode &gt; error=std::nullopt)</arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>ConnectionCallback</type>
      <name>callback_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>af8f718ed2eace1798e81b38dfb5cb796</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>ConnectionCompleteCallback</type>
      <name>connection_complete_callback_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a5b93268a91f09db0d253d31b67f8d8a1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>DataCallback</type>
      <name>data_callback_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>a11f548d7be31ff9d9d2f8bbd65b29222</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::atomic&lt; State &gt;</type>
      <name>state_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ConnectionManagerBase.html</anchorfile>
      <anchor>abedb391e5e1c103765e405407824518e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::InputHandlerBase</name>
    <filename>classphone__projection_1_1platform_1_1InputHandlerBase.html</filename>
    <base>phone_projection::core::IInputHandler</base>
    <member kind="function">
      <type></type>
      <name>InputHandlerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a43a08a2cb7fc3fa605e7bd172a137f3e</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>InputHandlerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a51f9fea16f68e9334d86b3e6553f508b</anchor>
      <arglist>(const InputHandlerBase &amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~InputHandlerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a5e4b4e4319ea2b86bfac79ed84d7adb6</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>add_supported_type</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a84c7c1afa0ec2c8a11f0d15909c94000</anchor>
      <arglist>(InputType type)</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; InputType &gt;</type>
      <name>get_supported_input_types</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a7100942ffe48e112abeaf229b8491b40</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>notify_input_received</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a0bae1a1a04b065aab98a05dc4e332f00</anchor>
      <arglist>(const core::Event &amp;event)</arglist>
    </member>
    <member kind="function">
      <type>InputHandlerBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a43e8c22fd43c6b3cb13501af9b1dafa9</anchor>
      <arglist>(const InputHandlerBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a6fe1422bb202c2d5d6c26330fb41b25c</anchor>
      <arglist>(InputCallback callback) override</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>Result&lt; void &gt;</type>
      <name>send_input</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a8fd44795fac6cba37ff78f91b4474a44</anchor>
      <arglist>(const core::Event &amp;event) override=0</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>Result&lt; void &gt;</type>
      <name>set_focus</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a0a2eb4d98c4ce66ad212e7d5d93d79b7</anchor>
      <arglist>(bool focused) override=0</arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>InputCallback</type>
      <name>callback_</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a62c6558117852f92ccfa767d7facfbfd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::vector&lt; InputType &gt;</type>
      <name>supported_types_</name>
      <anchorfile>classphone__projection_1_1platform_1_1InputHandlerBase.html</anchorfile>
      <anchor>a11cf62f250e151f0fb56f6e1d9512ddf</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::PlatformAdapterBase</name>
    <filename>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</filename>
    <base>phone_projection::core::IPlatformAdapter</base>
    <member kind="function">
      <type></type>
      <name>PlatformAdapterBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>ab32cb4201b93ce0c0e44f569ad23cbce</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>PlatformAdapterBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>aa67b3128ff5b6f5a7660db29aae1aaff</anchor>
      <arglist>(const PlatformAdapterBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>PlatformAdapterBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a45e46297885bbb6412b42930c233a497</anchor>
      <arglist>(PlatformAdapterBase &amp;&amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~PlatformAdapterBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a984e2f614d9d941941a8ad6abe50fc48</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type>core::ICapabilityProvider *</type>
      <name>get_capability_provider</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a8dcee6b3cf176da01c4246f51f4d20de</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IConnectionManager *</type>
      <name>get_connection_manager</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a00c54e0df7b322ddd3181c3f7fe164fe</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IInputHandler *</type>
      <name>get_input_handler</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a6dbb82d00e14ee5e5a55410fdc761e79</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>const Metadata &amp;</type>
      <name>get_metadata</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>afafcf9e3dfe1b55ee2935caad60ca20f</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::IResourceManager *</type>
      <name>get_resource_manager</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a2f5f5da25b416ea189282d0eac6ebd30</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IUiRenderer *</type>
      <name>get_ui_renderer</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>aee7a27cb1f09ce7a9af81ab8fb4cfa72</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a08d9dca3ecf968fa0314a753a916360d</anchor>
      <arglist>(const std::string &amp;config) override=0</arglist>
    </member>
    <member kind="function">
      <type>PlatformAdapterBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a5d6e55f11000cf9787fa79d76f4f9733</anchor>
      <arglist>(const PlatformAdapterBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type>PlatformAdapterBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a88df5f8f43dcdb4229362d04a84255c2</anchor>
      <arglist>(PlatformAdapterBase &amp;&amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>virtual Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a9ae668017118903be79c1a6bf381dbd6</anchor>
      <arglist>() override=0</arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::unique_ptr&lt; core::ICapabilityProvider &gt;</type>
      <name>capability_provider_</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a4a4af3cd131fe29673fa88c419d85329</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::unique_ptr&lt; core::IConnectionManager &gt;</type>
      <name>connection_manager_</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a0383d9cd815e6d23d3fec3483be8137b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::unique_ptr&lt; core::IInputHandler &gt;</type>
      <name>input_handler_</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a1c2c33525b60421535062546c5683c00</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>Metadata</type>
      <name>metadata_</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a5c700f67d1b4a018b693f09ee6eefe88</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::unique_ptr&lt; core::IResourceManager &gt;</type>
      <name>resource_manager_</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>a909f097e70c557205ae780d41ba90e0c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::unique_ptr&lt; core::IUiRenderer &gt;</type>
      <name>ui_renderer_</name>
      <anchorfile>classphone__projection_1_1platform_1_1PlatformAdapterBase.html</anchorfile>
      <anchor>af5f56e318ed17a325c4bd00ceab60d22</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::ResourceManagerBase</name>
    <filename>classphone__projection_1_1platform_1_1ResourceManagerBase.html</filename>
    <base>phone_projection::core::IResourceManager</base>
    <class kind="struct">phone_projection::platform::ResourceManagerBase::ResourceState</class>
    <member kind="function">
      <type></type>
      <name>ResourceManagerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a45b3e1bff7b2afb36ecead0216f2c0f8</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>ResourceManagerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>aee3ebb35ec78cf999aad160ec7e82043</anchor>
      <arglist>(const ResourceManagerBase &amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~ResourceManagerBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>ac8b2af370bb9e823b6f6acfc406d40dc</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_resource_available</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a3cb4c0cd77bb05d8e4d74acda8715091</anchor>
      <arglist>(ResourceType type) const override</arglist>
    </member>
    <member kind="function">
      <type>ResourceManagerBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a9e1ffbee17ad657355cf3e6d84f9abb0</anchor>
      <arglist>(const ResourceManagerBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a706d8921199fa23538ff925b8952919e</anchor>
      <arglist>(ResourceCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>release_resource</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a8d73b081dddda490eebf8a12e3640f1f</anchor>
      <arglist>(const std::string &amp;token) override</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a8f49f68b1b3330ef444819483c1e5e96</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function" protection="protected" static="yes">
      <type>static std::string</type>
      <name>generate_token</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a99305f7ce21a3a7fc8c74754aa34d662</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>ResourceCallback</type>
      <name>callback_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>af6d231acb8e5a16bf09d0eb8809ce185</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>a2ea8a580f1f707da89b0e89503312861</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>std::unordered_map&lt; ResourceType, ResourceState &gt;</type>
      <name>resource_state_</name>
      <anchorfile>classphone__projection_1_1platform_1_1ResourceManagerBase.html</anchorfile>
      <anchor>ab99116cebdbbf33305cbd2745ecac83f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::platform::ResourceManagerBase::ResourceState</name>
    <filename>structphone__projection_1_1platform_1_1ResourceManagerBase_1_1ResourceState.html</filename>
    <member kind="variable">
      <type>bool</type>
      <name>held</name>
      <anchorfile>structphone__projection_1_1platform_1_1ResourceManagerBase_1_1ResourceState.html</anchorfile>
      <anchor>a0dbfc5679028f1cdc82a676fea93e2ea</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1platform_1_1ResourceManagerBase_1_1ResourceState.html</anchorfile>
      <anchor>a237558d4767870e2ba3373abfb01f039</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>token</name>
      <anchorfile>structphone__projection_1_1platform_1_1ResourceManagerBase_1_1ResourceState.html</anchorfile>
      <anchor>a1e82d68c101a214e366f6f25abc3df2f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::Result</name>
    <filename>classphone__projection_1_1platform_1_1Result.html</filename>
    <templarg>typename T</templarg>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a18b03c9b2308a6dd8804663dd9e59a01</anchor>
      <arglist>(const T &amp;value)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a193782af1de81b261160dc2a269e3df1</anchor>
      <arglist>(std::error_code error)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>Result</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>aedfc764b4055a0f1c43cf562bc245b17</anchor>
      <arglist>(T &amp;&amp;value)</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>error</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a6aa14f6b978ecbb0c7ecee5c91736a3a</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_error</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a2f154c067c2bfa5e0e687fd10a3afee8</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_ok</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>aa60f34ab74828d022902295defbab6c7</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a33b2fa026b16e922c079d302e35b2f09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>const T &amp;</type>
      <name>value</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a4d0c650dc2d38ccd7c2b45ca60fbb935</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::error_code</type>
      <name>error_</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>af534744a68d8644174aa9ab9af21ec51</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>has_value_</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>a5d78226ea6cf77898c970ccb43729b4f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>T</type>
      <name>value_</name>
      <anchorfile>classphone__projection_1_1platform_1_1Result.html</anchorfile>
      <anchor>ae294009cde751f4ba94ba2a2ce6eaf34</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::platform::UiRendererBase</name>
    <filename>classphone__projection_1_1platform_1_1UiRendererBase.html</filename>
    <base>phone_projection::core::IUiRenderer</base>
    <member kind="function">
      <type></type>
      <name>UiRendererBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a9587fe70f53bedf7a356a6c081f59f0e</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>UiRendererBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a2dfd05ae13095f1e9902a87ba140968f</anchor>
      <arglist>(const UiRendererBase &amp;)=delete</arglist>
    </member>
    <member kind="function" virtualness="virtual">
      <type>virtual</type>
      <name>~UiRendererBase</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a97129add744de78a107cc341733b77bb</anchor>
      <arglist>()=default</arglist>
    </member>
    <member kind="function">
      <type>std::pair&lt; uint32_t, uint32_t &gt;</type>
      <name>get_surface_size</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>adb7b4c0e644c17f7ab4bee86ae4e2cd5</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>Result&lt; void &gt;</type>
      <name>invalidate</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>aa09e15ed9d9c695d3aaef4e63fb585ee</anchor>
      <arglist>() override=0</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>notify_template_change</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a2455777e02ca9b7f4df9fdbcce6a9554</anchor>
      <arglist>(TemplateType type, const std::string &amp;payload)</arglist>
    </member>
    <member kind="function">
      <type>UiRendererBase &amp;</type>
      <name>operator=</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a8fdd8af8bc021f68f8f1c9967a06635a</anchor>
      <arglist>(const UiRendererBase &amp;)=delete</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>aa55bfcdf3732157ce943f32d4a473ac9</anchor>
      <arglist>(TemplateCallback callback) override</arglist>
    </member>
    <member kind="function" virtualness="pure">
      <type>Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a35d0df9c922b958e2b665614cd9adc2a</anchor>
      <arglist>(TemplateType type, const std::string &amp;json_payload) override=0</arglist>
    </member>
    <member kind="function">
      <type>Result&lt; void &gt;</type>
      <name>set_surface_size</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a8f9e6683a90f940a9940b616b0f57727</anchor>
      <arglist>(uint32_t width, uint32_t height) override</arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>TemplateCallback</type>
      <name>callback_</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a7772a25c3eae686b9d170bdd2be7b27f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>uint32_t</type>
      <name>surface_height_</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>ad2c90751dd03e6f12493db9153c00837</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="protected">
      <type>uint32_t</type>
      <name>surface_width_</name>
      <anchorfile>classphone__projection_1_1platform_1_1UiRendererBase.html</anchorfile>
      <anchor>a643d5bfd79d6ac681db6398e82a011d9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::smart_cluster::SmartClusterAdapter</name>
    <filename>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</filename>
    <base>phone_projection::core::IPlatformAdapter</base>
    <member kind="function">
      <type></type>
      <name>SmartClusterAdapter</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>abc88383bed124870169884b3c026429e</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SmartClusterAdapter</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>af3b026c37cbb9aa87869fe65d3871ef8</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>core::ICapabilityProvider *</type>
      <name>get_capability_provider</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a1b01146a1b7ced5adfd10af0163e0879</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IConnectionManager *</type>
      <name>get_connection_manager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a115049820ab5c4de9d86b6419cdaa2ff</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::IInputHandler *</type>
      <name>get_input_handler</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>aab6b727ab74324e00a16bee554af8e56</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>const Metadata &amp;</type>
      <name>get_metadata</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a0eac0e062ad21f2bdf5da48cf0cc3eea</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::IResourceManager *</type>
      <name>get_resource_manager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a38f92e68dee83619bb6012d4863a13ea</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>SmartClusterCapabilityProvider *</type>
      <name>get_sc_capability_provider</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a604e87aa04eea25f6ba68537f47f0e3b</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>SmartClusterConnectionManager *</type>
      <name>get_sc_connection_manager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>aa81b545943b0e3d1630da3a1ac792743</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>SmartClusterInputHandler *</type>
      <name>get_sc_input_handler</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a0cdcc1822ac2032fa763da317316ed19</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>SmartClusterResourceManager *</type>
      <name>get_sc_resource_manager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a539c579aadb9f19e488d01d42278c5cb</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>SmartClusterUiRenderer *</type>
      <name>get_sc_ui_renderer</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>aa54cc85b6e670f00150042f4f066ddaf</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>core::IUiRenderer *</type>
      <name>get_ui_renderer</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a5c0eb0fea0cbd89d0a7e2a398a348af5</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>initialize</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a16e0d909af3499e663557e050e28dee8</anchor>
      <arglist>(const std::string &amp;config) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>shutdown</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a176707ee5b023582a683b9eda20c1338</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_authentication_result</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a303f513516982d7a72c10b5a52a56e37</anchor>
      <arglist>(bool success)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_established</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>ad9267f6b1de512daff0bfc12a255c04c</anchor>
      <arglist>(const core::Capabilities &amp;caps)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_device_discovered</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a74f027737d5d28b188e508289204c3ba</anchor>
      <arglist>(const core::VehicleProfile &amp;profile)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_disconnection</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a5ea9361f53fd08b30339a41b18f6f325</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_projection_started</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a7e34b625c9be5c91d269f69081329e09</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_projection_stopped</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>af39b9d1dd1d19bab0fb559e26893a79a</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>update_engine_rpm</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a29caaeefc0602f17c2d523c362b8189a</anchor>
      <arglist>(uint32_t rpm)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>update_fuel_level</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>ac42c1137564ae7b14e93bd22f476e805</anchor>
      <arglist>(float level_percent)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>update_navigation_arrow</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a0f2ea08949b9d1587b4aa9f26956cffc</anchor>
      <arglist>(const std::string &amp;direction, float distance_m)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>update_vehicle_speed</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a129520a35a38a51d968957e04f7d30e5</anchor>
      <arglist>(float speed_kmh)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>update_warning_lights</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a8573ee3f30477037742827fa81ff1a68</anchor>
      <arglist>(uint32_t warning_mask)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; SmartClusterCapabilityProvider &gt;</type>
      <name>capability_provider_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a07820a30846d35fcf3bbab84eec2ea65</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; SmartClusterConnectionManager &gt;</type>
      <name>connection_manager_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a7b4558c771923b7a08afac9de674bf05</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>initialized_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a8acc08ce3a96275fab183fecb53d064f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; SmartClusterInputHandler &gt;</type>
      <name>input_handler_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a741ca6b642adca984b66f5733b6dbc58</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>Metadata</type>
      <name>metadata_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>af48c97a648217e316e989868170b2b4c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; SmartClusterResourceManager &gt;</type>
      <name>resource_manager_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a41e4eb49e64829cbaecf87184e04efb5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::unique_ptr&lt; SmartClusterUiRenderer &gt;</type>
      <name>ui_renderer_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterAdapter.html</anchorfile>
      <anchor>a971a0cd80e025123868ceee7d11196ae</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::smart_cluster::SmartClusterCapabilityProvider</name>
    <filename>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</filename>
    <base>phone_projection::core::ICapabilityProvider</base>
    <member kind="function">
      <type></type>
      <name>SmartClusterCapabilityProvider</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</anchorfile>
      <anchor>abfc2b8da4e4a27a5cb8f6b9d1562047e</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SmartClusterCapabilityProvider</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</anchorfile>
      <anchor>aaeff45e19ebe9616f135b29fd0a59197</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>const core::Capabilities &amp;</type>
      <name>get_capabilities</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</anchorfile>
      <anchor>a7e982f217b5b15c434612a928e88565d</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; core::Capabilities &gt;</type>
      <name>negotiate_capabilities</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</anchorfile>
      <anchor>a168331f6bac6a1904a0f4e74c274dabb</anchor>
      <arglist>(const core::Capabilities &amp;requested) override</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>supports</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</anchorfile>
      <anchor>ad7b10de6f818cbd4511dff93ea0652dc</anchor>
      <arglist>(const std::string &amp;capability_name) const override</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::Capabilities</type>
      <name>capabilities_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterCapabilityProvider.html</anchorfile>
      <anchor>a73cf96ce1c315bb243e90a288ef064d7</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::smart_cluster::SmartClusterConnectionManager</name>
    <filename>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</filename>
    <base>phone_projection::core::IConnectionManager</base>
    <member kind="function">
      <type></type>
      <name>SmartClusterConnectionManager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>ac867d1d0d128cd4d6bda524d51b81788</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SmartClusterConnectionManager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>ae46dae33d4f32061458b7dc13b19a715</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>connect</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a90f25469e29a0fe9a9262bdf46b73bcc</anchor>
      <arglist>(const core::VehicleProfile &amp;profile) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>disconnect</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a3b531d1a5961ad827f82770ecff4e18b</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>State</type>
      <name>get_state</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>ae8f0e3fa75a1bbcd962e4d5db3e0be96</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a5b6517e961e4ff46383348f7c068a03c</anchor>
      <arglist>(ConnectionCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_can_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a71692e1dcb8de07071808fc915c04ecb</anchor>
      <arglist>(std::function&lt; void(uint32_t, const std::vector&lt; uint8_t &gt; &amp;)&gt; callback)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_connection_complete_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>ac9a5ed2675e3a10cf74eda86bf7ef239</anchor>
      <arglist>(ConnectionCompleteCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_data_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>ada51fd5c50c2d63f5dd6fbee16e45f31</anchor>
      <arglist>(DataCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>send_can_frame</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>ab44b2342e2642daf0c93e1ccea3468e2</anchor>
      <arglist>(uint32_t can_id, const std::vector&lt; uint8_t &gt; &amp;data)</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>send_data</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a7112b2c468f2108b66c618ef8bf29bcf</anchor>
      <arglist>(const std::vector&lt; uint8_t &gt; &amp;data) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_failure</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>afe5c7086c760b6eb3e909b3dcbcde187</anchor>
      <arglist>(core::ErrorCode error)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_connection_success</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a0a3e87131672df3330a7e46ec88e093b</anchor>
      <arglist>(const core::Capabilities &amp;caps)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_device_discovered</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a89653cadd9c9eb08f5e19386cc1b0e3d</anchor>
      <arglist>(const core::VehicleProfile &amp;profile)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_link_loss</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a1a9fa5a3f7d281e61fe48131f4d3c163</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::function&lt; void(uint32_t, const std::vector&lt; uint8_t &gt; &amp;)&gt;</type>
      <name>can_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a486a7f4f9658490899e3940763dfa998</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ConnectionCallback</type>
      <name>connection_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a7127c5dc5a1aba55295eb77a711dc045</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ConnectionCompleteCallback</type>
      <name>connection_complete_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a244718d998a025a0339d0405542cec94</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>core::VehicleProfile</type>
      <name>current_profile_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>af7d79e73c5de87a796fbd54fd1f77c22</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>DataCallback</type>
      <name>data_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a1d47fa545f8ca74ffef1a77326b856fc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::atomic&lt; bool &gt;</type>
      <name>running_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a67105a4190dba420aa4b95318eabe9c1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::thread</type>
      <name>simulation_thread_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a7e2fea0d7b05c28f57aeee6433a350ea</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>State</type>
      <name>state_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterConnectionManager.html</anchorfile>
      <anchor>a339e29fa92870f79735885dea0e3dc1e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::smart_cluster::SmartClusterInputHandler</name>
    <filename>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</filename>
    <base>phone_projection::core::IInputHandler</base>
    <member kind="function">
      <type></type>
      <name>SmartClusterInputHandler</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a0b17f024794f1e3349397ed147d3bd1f</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SmartClusterInputHandler</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a0227fabcef21a6d4f04918ce6b1ea4a9</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>std::vector&lt; InputType &gt;</type>
      <name>get_supported_input_types</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a14e25f0a0981c193bf48c7d5a9ca6cab</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>ae89478ff8cede5ae54ce95b0ee14a33e</anchor>
      <arglist>(InputCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>send_input</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a277c5b39c115ee22d64ca6bdb09c5bad</anchor>
      <arglist>(const core::Event &amp;event) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>set_focus</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a8d715398444488057fc5886aa43cddc2</anchor>
      <arglist>(bool focused) override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_hardware_key</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a395bfa5b53e99c1de12c17645253fe99</anchor>
      <arglist>(uint32_t key_code, bool pressed, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_rotary</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a26e7d2d96e47b4febf9acd5450b3c7c3</anchor>
      <arglist>(core::RotaryEvent::Action action, int32_t steps, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>simulate_stalk_control</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>ae99917a55cc4de56d8f16634b4d5cd45</anchor>
      <arglist>(uint32_t stalk_id, int32_t position, const std::string &amp;session_id=&quot;&quot;)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>bool</type>
      <name>focused_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>ab0c0ed6016b1a61c78abee8ee4183709</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>InputCallback</type>
      <name>input_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterInputHandler.html</anchorfile>
      <anchor>a2b88c8ff2fd9243c3fcd73e6e19be97c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::smart_cluster::SmartClusterResourceManager</name>
    <filename>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</filename>
    <base>phone_projection::core::IResourceManager</base>
    <class kind="struct">phone_projection::smart_cluster::SmartClusterResourceManager::ResourceInfo</class>
    <member kind="enumeration">
      <type></type>
      <name>Priority</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a5db7562726c4d41a16d804481482c5a2</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html" anchor="a5db7562726c4d41a16d804481482c5a2a3b44442a15561b01eb107a05ef230c8c">SafetyCritical</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html" anchor="a5db7562726c4d41a16d804481482c5a2a655d20c1ca69519ca647684edbb2db35">High</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html" anchor="a5db7562726c4d41a16d804481482c5a2a960b44c579bc2f6818d2daaf9e4c16f0">Normal</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html" anchor="a5db7562726c4d41a16d804481482c5a2a28d0edd045e05cf5af64e35ae0c4c6ef">Low</enumvalue>
    </member>
    <member kind="function">
      <type></type>
      <name>SmartClusterResourceManager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a17be4a34b28135c2da9ac267929f3d97</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SmartClusterResourceManager</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a22dcbe49089fc26d3d7f3b94aa40b09c</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>bool</type>
      <name>is_resource_available</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a9fe0b80848e56c5915e719765d684b59</anchor>
      <arglist>(ResourceType type) const override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a6d7c602f884cccba191e791dd2b9d0d7</anchor>
      <arglist>(ResourceCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>release_resource</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a4e821e744a7d4513a8cdc980166cb218</anchor>
      <arglist>(const std::string &amp;token) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; ResourceGrant &gt;</type>
      <name>request_resource</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>ad432a13e35730eff52255fe986da1cc2</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; ResourceGrant &gt;</type>
      <name>request_resource_with_priority</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a3243243ee64f183a6a9bded0cc6533d7</anchor>
      <arglist>(ResourceType type, const std::string &amp;session_id, Priority priority)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::map&lt; std::string, ResourceInfo &gt;</type>
      <name>granted_resources_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>aed90dd3fbf3b98067be27e3408bfd25d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::mutex</type>
      <name>mutex_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a11eac6a75e0e51ca88b07c01a326ed0b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>ResourceCallback</type>
      <name>resource_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a5a01304110b69fb84c8587ef949f03e9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::map&lt; ResourceType, int &gt;</type>
      <name>resource_counts_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager.html</anchorfile>
      <anchor>a7db21f8e9b975ef97ca19580cbc9a0b6</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>phone_projection::smart_cluster::SmartClusterResourceManager::ResourceInfo</name>
    <filename>structphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager_1_1ResourceInfo.html</filename>
    <member kind="variable">
      <type>std::chrono::steady_clock::time_point</type>
      <name>granted_time</name>
      <anchorfile>structphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a755af5f77541b178099581da5e65ac50</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>Priority</type>
      <name>priority</name>
      <anchorfile>structphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>aef809058f085a9158f39e5f428888914</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>session_id</name>
      <anchorfile>structphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a0c4e468200212f1eeb7b98ed685ba8f3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>std::string</type>
      <name>token</name>
      <anchorfile>structphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a39561d16d83d6e498d786a42a3e56845</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>ResourceType</type>
      <name>type</name>
      <anchorfile>structphone__projection_1_1smart__cluster_1_1SmartClusterResourceManager_1_1ResourceInfo.html</anchorfile>
      <anchor>a31ceb6d8c24bd1e3d0d4af7a8586cba7</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="class">
    <name>phone_projection::smart_cluster::SmartClusterUiRenderer</name>
    <filename>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</filename>
    <base>phone_projection::core::IUiRenderer</base>
    <member kind="enumeration">
      <type></type>
      <name>SCTemplateType</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>ae834823b785c08e0962f3c92a9c4b0b3</anchor>
      <arglist></arglist>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3a8a9a81b508d09db3f9755c93ee4ecfef">SpeedometerTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3a3939ca38210c4341742a6aa596fe0943">TachometerTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3a4d6933b3fe83c4aa57934b791b6475b6">FuelGaugeTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3a61ce3a84ad1dbec6cc9e5cbd452a7727">TemperatureGaugeTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3adcad95d2b21268f6997052abcf8a9b79">WarningLightsTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3aa14d01f244fe37e0caeb1bc02ad534f5">IndicatorLightsTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3ad023e7fc5a9aa1ed57030ff44d19f1b9">NavigationArrowTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3ab27ecdb590af26403e50722e394118c2">TurnByTurnTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3a632592e9a68e4148ef346b6408083c91">TripComputerTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3ae0753b1807f965fc8236e3d68a8e1ac9">DriverAssistTemplate</enumvalue>
      <enumvalue file="classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html" anchor="ae834823b785c08e0962f3c92a9c4b0b3a90589c47f06eb971d548591f23c285af">Custom</enumvalue>
    </member>
    <member kind="function">
      <type></type>
      <name>SmartClusterUiRenderer</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>aab627bfc67ae012e2d9df2a4b9b9d8eb</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>~SmartClusterUiRenderer</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a57108f5d6a736c8d8caf5efb3254bf64</anchor>
      <arglist>() override=default</arglist>
    </member>
    <member kind="function">
      <type>SCTemplateType</type>
      <name>get_last_sc_template_type</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>ad1a9439761f480787073aa0b2c737ff2</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_last_template_payload</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a32f9063f4e7b9f07f4e6ba3ac14c00cd</anchor>
      <arglist>() const</arglist>
    </member>
    <member kind="function">
      <type>std::pair&lt; uint32_t, uint32_t &gt;</type>
      <name>get_surface_size</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a7e892f52c2e691dd88d0e2a63e8effdd</anchor>
      <arglist>() const override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>invalidate</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>ac8b92bd796da98fe2edc1a81b5c8cf64</anchor>
      <arglist>() override</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_callback</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>af59b1bcf6cf10a5f50cb0a1cb2cfbb13</anchor>
      <arglist>(TemplateCallback callback) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>render_template</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a52a97963591b1289a4b77e701c181ab9</anchor>
      <arglist>(TemplateType type, const std::string &amp;json_payload) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>set_navigation_arrow</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a7f9610d0c6321c7f29ff647ee277c84b</anchor>
      <arglist>(const std::string &amp;arrow_type, float distance_m)</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>set_surface_size</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a66bd16b3c8fbe9c095362819fc14a03a</anchor>
      <arglist>(uint32_t width, uint32_t height) override</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>set_warning_light</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a286c97b8e2aa0c48937deedb6b0d6e0d</anchor>
      <arglist>(const std::string &amp;light_name, bool active, const std::string &amp;color=&quot;amber&quot;)</arglist>
    </member>
    <member kind="function">
      <type>core::Result&lt; void &gt;</type>
      <name>update_gauge_value</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>addb74d64d93538233dd245d5d4e21c47</anchor>
      <arglist>(const std::string &amp;gauge_name, float value, const std::string &amp;unit=&quot;&quot;)</arglist>
    </member>
    <member kind="variable" protection="private">
      <type>SCTemplateType</type>
      <name>last_sc_template_type_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>ae1489ef296aad2ce7f32d70e26fc41f1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>std::string</type>
      <name>last_template_payload_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>aa922605cc22906213f133d122154bab1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TemplateType</type>
      <name>last_template_type_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a78faf4acc25dfd61155b8b3d24bc4cae</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>uint32_t</type>
      <name>surface_height_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a17fbee4b8c3da4518cf04db94f22d8e2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>uint32_t</type>
      <name>surface_width_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a36b6b89cc3eecdca5c3b09a36e9da7f0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable" protection="private">
      <type>TemplateCallback</type>
      <name>template_callback_</name>
      <anchorfile>classphone__projection_1_1smart__cluster_1_1SmartClusterUiRenderer.html</anchorfile>
      <anchor>a84976832fb928bb85e59a491d14e588e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>std::is_error_code_enum&lt; phone_projection::core::ErrorCode &gt;</name>
    <filename>structstd_1_1is__error__code__enum_3_01phone__projection_1_1core_1_1ErrorCode_01_4.html</filename>
  </compound>
  <compound kind="namespace">
    <name>phone_projection</name>
    <filename>namespacephone__projection.html</filename>
    <namespace>phone_projection::android_auto</namespace>
    <namespace>phone_projection::carplay</namespace>
    <namespace>phone_projection::common</namespace>
    <namespace>phone_projection::core</namespace>
    <namespace>phone_projection::ivi</namespace>
    <namespace>phone_projection::platform</namespace>
    <namespace>phone_projection::smart_cluster</namespace>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::android_auto</name>
    <filename>namespacephone__projection_1_1android__auto.html</filename>
    <class kind="class">phone_projection::android_auto::AndroidAutoAdapter</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoCapabilityProvider</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoConnectionManager</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoInputHandler</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoResourceManager</class>
    <class kind="class">phone_projection::android_auto::AndroidAutoUiRenderer</class>
    <class kind="class">phone_projection::android_auto::Result</class>
    <member kind="function">
      <type>void</type>
      <name>register_android_auto_adapter</name>
      <anchorfile>namespacephone__projection_1_1android__auto.html</anchorfile>
      <anchor>a060e259230e2193fe4d429ddc2b56323</anchor>
      <arglist>()</arglist>
    </member>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::carplay</name>
    <filename>namespacephone__projection_1_1carplay.html</filename>
    <class kind="class">phone_projection::carplay::CarPlayAdapter</class>
    <class kind="class">phone_projection::carplay::CarPlayCapabilityProvider</class>
    <class kind="class">phone_projection::carplay::CarPlayConnectionManager</class>
    <class kind="class">phone_projection::carplay::CarPlayInputHandler</class>
    <class kind="class">phone_projection::carplay::CarPlayResourceManager</class>
    <class kind="class">phone_projection::carplay::CarPlayUiRenderer</class>
    <class kind="class">phone_projection::carplay::Result</class>
    <member kind="function">
      <type>void</type>
      <name>force_carplay_adapter_registration</name>
      <anchorfile>namespacephone__projection_1_1carplay.html</anchorfile>
      <anchor>a6ad9735a44285ea4ea381b791f51d375</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>register_carplay_adapter</name>
      <anchorfile>namespacephone__projection_1_1carplay.html</anchorfile>
      <anchor>a6f3c1af07c588fef1c4d4e7e8d43b29c</anchor>
      <arglist>()</arglist>
    </member>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::common</name>
    <filename>namespacephone__projection_1_1common.html</filename>
    <class kind="class">phone_projection::common::ConcurrentQueue</class>
    <class kind="class">phone_projection::common::JsonConfig</class>
    <class kind="class">phone_projection::common::Logger</class>
    <class kind="class">phone_projection::common::ScopedTimer</class>
    <class kind="class">phone_projection::common::ThreadPool</class>
    <member kind="enumeration">
      <type></type>
      <name>LogLevel</name>
      <anchorfile>namespacephone__projection_1_1common.html</anchorfile>
      <anchor>a66e5d54cd896c2a07eb07488509dd2d6</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6add4ec0ac4e58f7c32a01244ae91150b1">Trace</enumvalue>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6aa603905470e2a5b8c13e96b579ef0dba">Debug</enumvalue>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6a4059b0251f66a18cb56f544728796875">Info</enumvalue>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6a56525ae64d370c0b448ac0d60710ef17">Warn</enumvalue>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6a902b0d55fddef6f8d651fe1035b7d4bd">Error</enumvalue>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6a278d01e5af56273bae1bb99a98b370cd">Critical</enumvalue>
      <enumvalue file="namespacephone__projection_1_1common.html" anchor="a66e5d54cd896c2a07eb07488509dd2d6ad15305d7a4e34e02489c74a5ef542f36">Off</enumvalue>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>generate_uuid</name>
      <anchorfile>namespacephone__projection_1_1common.html</anchorfile>
      <anchor>afa8263eec9a477e2819b4384ddfca7d2</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::string</type>
      <name>get_timestamp_iso8601</name>
      <anchorfile>namespacephone__projection_1_1common.html</anchorfile>
      <anchor>a473125d9c9d58c01fecc119e8227bdfd</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>int64_t</type>
      <name>get_timestamp_ms</name>
      <anchorfile>namespacephone__projection_1_1common.html</anchorfile>
      <anchor>af90b870515b21cf033873d27cf2cd84c</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>void</type>
      <name>sleep_for</name>
      <anchorfile>namespacephone__projection_1_1common.html</anchorfile>
      <anchor>a7c4a1d29de65e44fa7cc73783e64ef71</anchor>
      <arglist>(std::chrono::milliseconds duration)</arglist>
    </member>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::core</name>
    <filename>namespacephone__projection_1_1core.html</filename>
    <class kind="struct">phone_projection::core::AuthCredentials</class>
    <class kind="class">phone_projection::core::AuthenticationManagerImpl</class>
    <class kind="struct">phone_projection::core::AuthEvent</class>
    <class kind="struct">phone_projection::core::AuthResult</class>
    <class kind="struct">phone_projection::core::Capabilities</class>
    <class kind="class">phone_projection::core::ConfigManagerImpl</class>
    <class kind="struct">phone_projection::core::DiagnosticEvent</class>
    <class kind="class">phone_projection::core::ErrorHandlerImpl</class>
    <class kind="struct">phone_projection::core::Event</class>
    <class kind="class">phone_projection::core::EventRouterImpl</class>
    <class kind="class">phone_projection::core::IAuthenticationManager</class>
    <class kind="class">phone_projection::core::ICapabilityProvider</class>
    <class kind="class">phone_projection::core::IConfigurationManager</class>
    <class kind="class">phone_projection::core::IConnectionManager</class>
    <class kind="class">phone_projection::core::IErrorHandler</class>
    <class kind="class">phone_projection::core::IEventRouter</class>
    <class kind="class">phone_projection::core::IInputHandler</class>
    <class kind="class">phone_projection::core::ILifecycleManager</class>
    <class kind="class">phone_projection::core::ILoggingDiagnosticsManager</class>
    <class kind="class">phone_projection::core::IPlatformAdapter</class>
    <class kind="class">phone_projection::core::IProjectionMiddleware</class>
    <class kind="class">phone_projection::core::IResourceManager</class>
    <class kind="class">phone_projection::core::ISessionManager</class>
    <class kind="class">phone_projection::core::ITimedOperation</class>
    <class kind="class">phone_projection::core::IUiRenderer</class>
    <class kind="struct">phone_projection::core::KeyEvent</class>
    <class kind="class">phone_projection::core::LifecycleManagerImpl</class>
    <class kind="struct">phone_projection::core::LogEntry</class>
    <class kind="class">phone_projection::core::LoggingDiagnosticsManagerImpl</class>
    <class kind="struct">phone_projection::core::LogRotationConfig</class>
    <class kind="struct">phone_projection::core::PerformanceMetrics</class>
    <class kind="class">phone_projection::core::ProjectionMiddlewareImpl</class>
    <class kind="class">phone_projection::core::Result</class>
    <class kind="class">phone_projection::core::Result&lt; void &gt;</class>
    <class kind="struct">phone_projection::core::RotaryEvent</class>
    <class kind="class">phone_projection::core::SessionManagerImpl</class>
    <class kind="struct">phone_projection::core::SubscriptionEntry</class>
    <class kind="class">phone_projection::core::TimedOperationImpl</class>
    <class kind="struct">phone_projection::core::TouchEvent</class>
    <class kind="struct">phone_projection::core::VehicleProfile</class>
    <class kind="struct">phone_projection::core::VoiceEvent</class>
    <member kind="typedef">
      <type>std::function&lt; void(const DiagnosticEvent &amp;)&gt;</type>
      <name>DiagnosticCallback</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>ad296f5774add1bd41d0ea9ee521791e3</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>IEventRouter::EventHandler</type>
      <name>EventHandler</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a942fc47c18cc9237cc37a8afa369ce21</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>IEventRouter::SubscriptionToken</type>
      <name>SubscriptionToken</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a1a96e11c7e4c608dddba0fb33fd514d0</anchor>
      <arglist></arglist>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>AuthMethod</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a8bbe50cc92a0af54fbd002f018b720f0</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a8bbe50cc92a0af54fbd002f018b720f0a6adf97f83acf6453d4a6a4b1070f3754">None</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a8bbe50cc92a0af54fbd002f018b720f0ae78e14c5f18f793bdcd4726766f0fa44">Pin</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a8bbe50cc92a0af54fbd002f018b720f0aeb0f48a107df1a0f343d4cd513b555e6">Certificate</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a8bbe50cc92a0af54fbd002f018b720f0a54699d9a7e6df4edbca4053281b2458e">OAuth</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a8bbe50cc92a0af54fbd002f018b720f0a90589c47f06eb971d548591f23c285af">Custom</enumvalue>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>AuthState</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a2d2c3debc9da23fc1bc404bf6563a33c</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a2d2c3debc9da23fc1bc404bf6563a33cab403ce880ed2c28d0784a2430a9b6eda">Unauthenticated</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a2d2c3debc9da23fc1bc404bf6563a33caedb214653d9f3cecd840463790ac2894">Authenticating</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a2d2c3debc9da23fc1bc404bf6563a33caa927b3e1f83aa1b3c6feff945ca18f77">Authenticated</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a2d2c3debc9da23fc1bc404bf6563a33cae4e299ec450c8d64b32addb5d443a7f4">AuthFailed</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a2d2c3debc9da23fc1bc404bf6563a33cad222a99652644031bff94a847adad017">AuthExpired</enumvalue>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>DiagnosticEventType</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>aed179114f4923e27ab24175126ae9fa6</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6a9d8676572d3fd89058b2a6d2ded53fec">SessionStateChange</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6a420102bd6bf05ebefe840c995b2f6db8">ConnectionEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6a504394857e811b4466bdc9c37e635198">ResourceEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6a26a31ea8a852cfad116652860dc1580c">InputEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6adb44b8662e4444dfb148231d05f560e8">RenderEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6a7dd2cbfcf9551a45116430a665afef8b">AuthenticationEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6a87d5da8597b2f703da2465ca3e9c3be9">ConfigurationEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6ad9b024b1a3a8208b7edc8eb711ff441e">ErrorEvent</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6aa4746febfd3b0f84faebb1acbc84449f">PerformanceMetric</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="aed179114f4923e27ab24175126ae9fa6ac8b0247e97b3b6334312cddb4de4182e">CustomEvent</enumvalue>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>ErrorCode</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a6df154cc892dda76b56c95f85efe1b0b</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba505a83f220c02df2f85c3810cd9ceb38">Success</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba999a3e96785a44f4829c7e95f5497432">SessionNotFound</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba06a7bffd7a6eecf957b889c311a10282">SessionAlreadyExists</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba115f55466d5e62f379ef0cbc460691b9">SessionInvalidState</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba333140bf41d78a46c83d60c0bc1387cf">SessionTimeout</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0baaf98071f760be899f4fcf1d53a29ba17">ConnectionFailed</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0bac1763a62193449f309afa340c9163ea9">ConnectionLost</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0bafb35ac6d1d4142e44d615d7cc11a92a2">ConnectionRejected</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba422ecce12ff7a0c5c66621f3f196a7e6">TransportUnavailable</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0bafbc37d5548ae3a76dee87d4fc66fa740">ResourceUnavailable</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba8847d1e1ff603a22fcb219790a90c149">ResourceBusy</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba8cf4a8dfb8bbd83705fedda3c47b3916">ResourceDenied</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba8743a41d2fbe9f29db59fc1f2782f20d">ConfigNotFound</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba9ba8b708499288524220c0035a928286">ConfigInvalid</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0baf04feff3a005cfb76e1ac3c52af1aae3">ConfigParseError</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba3e7c2933d30ab6bd251756926e8bdccc">AdapterNotFound</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0baf03d8a29b176fd65a79141bb901ff30f">AdapterLoadFailed</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0baadeea4b5d5b86740b29367ac8c181ce4">AdapterIncompatible</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba997ca4ce119685f40f03a9a8a6c5346e">NotImplemented</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba8462b58246e70e5c83e5b939a9332cb5">InternalError</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0ba253ca7dd096ee0956cccee4d376cab8b">InvalidArgument</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a6df154cc892dda76b56c95f85efe1b0bafb22b5e01ca3aed5bd5d7af605e8dc1b">OperationCancelled</enumvalue>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>EventType</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a3441ce47828de3b170beee7b5d8789d2</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a7e295498436146813ac1c331705d6732">SessionCreated</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2aaf983b91dc0a610a10ce9b60830c5e16">SessionConnected</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2ae1c0efb07ea1a67bf9a188492c172e2d">SessionDisconnected</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a3f3f6440732e48efdee27bb1512f6838">SessionError</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a8eb2c69aea7aaea6dbbba206f1ed8f8b">SessionCapabilityChanged</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2ad2f5e60f180730fbb34c836cb27af5bc">TouchDown</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a5067051e35d09f4294ce3a5b9a14c674">TouchUp</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a56fe6aaf5b4871df3eb6300b30e96433">TouchMove</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2aa02cd2e34115a4c1d57b513613077142">RotaryClockwise</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2ae4f78a28a8cf15690869ea0885d3862d">RotaryCounterClockwise</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a57a8103b464e1f95e62e210c0591bd61">RotaryPress</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a65a1aa093fcf3acd50b318f1942c02f5">KeyPress</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a17ee17cec34ff017c382ba1ce8dc4cdc">KeyRelease</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a722d0929561f3b46d5065ae08d4add48">VoiceCommand</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2abee059c2f5d668a39122cc8032614896">AudioFocusGained</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a5263682e3a301b39aa08cd137746ebc2">AudioFocusLost</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2ae50a46cdc335343a1adc14bc400067a3">VideoFocusGained</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2af62e416bc7ed93be788c2d30e8f632d6">VideoFocusLost</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2ad53bf0678ed8a8ffc1e8da7c8b02a202">NavigationFocusGained</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2adc71c40b8f17493ced873a6773f8cfa0">NavigationFocusLost</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a995168515616f65f44ee64de0fa96031">ConfigChanged</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a0c858d3ae552348886682fa56b28d6cf">ProfileChanged</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2ac81df6023190fb3d97d4972ba5a49a36">AdapterLoaded</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a5fb8bf67a7227d68e11ea0f3d728c5a4">AdapterUnloaded</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a3441ce47828de3b170beee7b5d8789d2a16d656e26f4f7001e662f4ec62352bfc">AdapterError</enumvalue>
    </member>
    <member kind="enumeration">
      <type></type>
      <name>SessionState</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a9a1d69999324c2758b4b01884f5a9d6e</anchor>
      <arglist></arglist>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6eae599161956d626eda4cb0a5ffb85271c">Idle</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6ea104176938510a45aa9db79fd79dadec3">Discovering</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6eae321c53b354930ba96f0243e652df458">Connecting</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6ea2ec0d16e4ca169baedb9b2d50ec5c6d7">Connected</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6eaedb214653d9f3cecd840463790ac2894">Authenticating</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6eae7d31fc0602fb2ede144d18cdffd816b">Ready</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6ea92401ea28d1bf65152ba98564009dd72">Projecting</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6ea10b0501000c144cb2a7424bd45e1bcde">Disconnecting</enumvalue>
      <enumvalue file="namespacephone__projection_1_1core.html" anchor="a9a1d69999324c2758b4b01884f5a9d6ea902b0d55fddef6f8d651fe1035b7d4bd">Error</enumvalue>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; IAuthenticationManager &gt;</type>
      <name>create_authentication_manager</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a4a35c07fc63960c751b8864e4b58fec0</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; IConfigurationManager &gt;</type>
      <name>create_config_manager</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a9b99b35a2005d402553be3c952f82c57</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; IErrorHandler &gt;</type>
      <name>create_error_handler</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>aeeb957e79705c88c708401a00c7576ae</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; IEventRouter &gt;</type>
      <name>create_event_router</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>ad48862abec8d52e5e42b657651b38ed5</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; ILifecycleManager &gt;</type>
      <name>create_lifecycle_manager</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a3eb493a60e705d7da382292d10529b4f</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; ILoggingDiagnosticsManager &gt;</type>
      <name>create_logging_diagnostics_manager</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a012b9912b2780d77ea1e7cbcc2580369</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; IProjectionMiddleware &gt;</type>
      <name>create_projection_middleware</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>ae9ab64b9248e2cd89348815a122a65c6</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::unique_ptr&lt; ISessionManager &gt;</type>
      <name>create_session_manager</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>a999f87df5e82df3c619b89d67c147d72</anchor>
      <arglist>()</arglist>
    </member>
    <member kind="function">
      <type>std::error_code</type>
      <name>make_error_code</name>
      <anchorfile>namespacephone__projection_1_1core.html</anchorfile>
      <anchor>aa6ec085fd211700825d8a8c6e75238f7</anchor>
      <arglist>(ErrorCode e)</arglist>
    </member>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::ivi</name>
    <filename>namespacephone__projection_1_1ivi.html</filename>
    <class kind="class">phone_projection::ivi::IVIAdapter</class>
    <class kind="class">phone_projection::ivi::IVICapabilityProvider</class>
    <class kind="class">phone_projection::ivi::IVIConnectionManager</class>
    <class kind="class">phone_projection::ivi::IVIInputHandler</class>
    <class kind="class">phone_projection::ivi::IVIResourceManager</class>
    <class kind="class">phone_projection::ivi::IVIUiRenderer</class>
    <member kind="function">
      <type>void</type>
      <name>register_ivi_adapter</name>
      <anchorfile>namespacephone__projection_1_1ivi.html</anchorfile>
      <anchor>aa3681472e58ffe7cd03c58e2a8bf7f57</anchor>
      <arglist>()</arglist>
    </member>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::platform</name>
    <filename>namespacephone__projection_1_1platform.html</filename>
    <class kind="class">phone_projection::platform::AdapterFactory</class>
    <class kind="class">phone_projection::platform::AdapterRegistrar</class>
    <class kind="class">phone_projection::platform::CapabilityProviderBase</class>
    <class kind="class">phone_projection::platform::ConnectionManagerBase</class>
    <class kind="class">phone_projection::platform::InputHandlerBase</class>
    <class kind="class">phone_projection::platform::PlatformAdapterBase</class>
    <class kind="class">phone_projection::platform::ResourceManagerBase</class>
    <class kind="class">phone_projection::platform::Result</class>
    <class kind="class">phone_projection::platform::UiRendererBase</class>
  </compound>
  <compound kind="namespace">
    <name>phone_projection::smart_cluster</name>
    <filename>namespacephone__projection_1_1smart__cluster.html</filename>
    <class kind="class">phone_projection::smart_cluster::SmartClusterAdapter</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterCapabilityProvider</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterConnectionManager</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterInputHandler</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterResourceManager</class>
    <class kind="class">phone_projection::smart_cluster::SmartClusterUiRenderer</class>
    <member kind="function">
      <type>void</type>
      <name>register_smart_cluster_adapter</name>
      <anchorfile>namespacephone__projection_1_1smart__cluster.html</anchorfile>
      <anchor>a24456543836325a2b741e2b6029840b1</anchor>
      <arglist>()</arglist>
    </member>
  </compound>
  <compound kind="namespace">
    <name>std</name>
    <filename>namespacestd.html</filename>
    <class kind="struct">std::is_error_code_enum&lt; phone_projection::core::ErrorCode &gt;</class>
  </compound>
  <compound kind="dir">
    <name>include/android_auto</name>
    <path>include/android_auto/</path>
    <filename>dir_57e9ce07f3e89f2bec0c4d545a55fc62.html</filename>
    <file>android_auto_adapter.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/android_auto</name>
    <path>src/android_auto/</path>
    <filename>dir_d2083b2dfa3b9a331f94bd05a94545e4.html</filename>
    <file>android_auto_adapter.cpp</file>
  </compound>
  <compound kind="dir">
    <name>include/carplay</name>
    <path>include/carplay/</path>
    <filename>dir_e3bd182eef91b473da522b675665e604.html</filename>
    <file>carplay_adapter.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/carplay</name>
    <path>src/carplay/</path>
    <filename>dir_ccfe5d36f6a819af69c96dcb3c4d4230.html</filename>
    <file>carplay_adapter.cpp</file>
  </compound>
  <compound kind="dir">
    <name>include/common</name>
    <path>include/common/</path>
    <filename>dir_0966d06610f72609fd9aa4979c2b5a92.html</filename>
    <file>common.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/common</name>
    <path>src/common/</path>
    <filename>dir_fdedb0aba14d44ce9d99bc100e026e6a.html</filename>
    <file>common.cpp</file>
  </compound>
  <compound kind="dir">
    <name>include/core</name>
    <path>include/core/</path>
    <filename>dir_3d69f64eaf81436fe2b22361382717e5.html</filename>
    <file>auth_manager.hpp</file>
    <file>interfaces.hpp</file>
    <file>logging_diagnostics.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/core</name>
    <path>src/core/</path>
    <filename>dir_aebb8dcc11953d78e620bbef0b9e2183.html</filename>
    <file>auth_manager.cpp</file>
    <file>config_manager.cpp</file>
    <file>error_handler.cpp</file>
    <file>event_router.cpp</file>
    <file>lifecycle_manager.cpp</file>
    <file>logging_diagnostics.cpp</file>
    <file>projection_middleware.cpp</file>
    <file>session_manager.cpp</file>
  </compound>
  <compound kind="dir">
    <name>include</name>
    <path>include/</path>
    <filename>dir_d44c64559bbebec7f509842c48db8b23.html</filename>
    <dir>include/android_auto</dir>
    <dir>include/carplay</dir>
    <dir>include/common</dir>
    <dir>include/core</dir>
    <dir>include/ivi</dir>
    <dir>include/platform</dir>
    <dir>include/smart_cluster</dir>
  </compound>
  <compound kind="dir">
    <name>include/ivi</name>
    <path>include/ivi/</path>
    <filename>dir_fb4f116bd43b57f13389068c3b1aaf46.html</filename>
    <file>ivi_adapter.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/ivi</name>
    <path>src/ivi/</path>
    <filename>dir_5aa14fc82dc2ad4f2ad6e0b7ead1d21c.html</filename>
    <file>ivi_adapter.cpp</file>
  </compound>
  <compound kind="dir">
    <name>include/platform</name>
    <path>include/platform/</path>
    <filename>dir_ac186d3e8926949364e5821f25491cc3.html</filename>
    <file>capability_provider.hpp</file>
    <file>connection_manager.hpp</file>
    <file>input_handler.hpp</file>
    <file>platform_adapter.hpp</file>
    <file>resource_manager.hpp</file>
    <file>ui_renderer.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/platform</name>
    <path>src/platform/</path>
    <filename>dir_4b68c2fef3e151b6b93d5e93b14f1857.html</filename>
    <file>capability_provider.cpp</file>
    <file>connection_manager.cpp</file>
    <file>input_handler.cpp</file>
    <file>platform_adapter.cpp</file>
    <file>resource_manager.cpp</file>
    <file>ui_renderer.cpp</file>
  </compound>
  <compound kind="dir">
    <name>include/smart_cluster</name>
    <path>include/smart_cluster/</path>
    <filename>dir_e9db9e1c3c332b9959f1c909dcabc407.html</filename>
    <file>smart_cluster_adapter.hpp</file>
  </compound>
  <compound kind="dir">
    <name>src/smart_cluster</name>
    <path>src/smart_cluster/</path>
    <filename>dir_ce1e5190db1f06d2623f7ac60c1cf78c.html</filename>
    <file>smart_cluster_adapter.cpp</file>
  </compound>
  <compound kind="dir">
    <name>src</name>
    <path>src/</path>
    <filename>dir_68267d1309a1af8e8297ef4c3efbcdba.html</filename>
    <dir>src/android_auto</dir>
    <dir>src/carplay</dir>
    <dir>src/common</dir>
    <dir>src/core</dir>
    <dir>src/ivi</dir>
    <dir>src/platform</dir>
    <dir>src/smart_cluster</dir>
  </compound>
</tagfile>
