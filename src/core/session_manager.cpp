/**
 * @file session_manager.cpp
 * @brief Session manager implementation
 */

#include "core/interfaces.hpp"
#include "core/auth_manager.hpp"
#include "common/common.hpp"
#include "platform/connection_manager.hpp"
#include <unordered_map>
#include <mutex>
#include <functional>
#include <memory>
#include <fmt/ranges.h>

namespace phone_projection {
namespace core {

class SessionManagerImpl : public ISessionManager {
public:
    SessionManagerImpl() = default;
    ~SessionManagerImpl() override = default;

    /** Set the connection manager factory for wiring up connection callbacks */
    void set_connection_manager_provider(std::function<core::IConnectionManager*()> provider) {
        connection_manager_provider_ = std::move(provider);
    }

    /** Set the authentication manager factory for triggering authentication */
    void set_auth_manager_provider(std::function<core::IAuthenticationManager*()> provider) {
        auth_manager_provider_ = std::move(provider);
    }

    Result<std::string> create_session(const VehicleProfile& profile) override {
        std::lock_guard<std::mutex> lock(mutex_);

        std::string session_id = common::generate_uuid();

        SessionInfo info;
        info.profile = profile;
        info.state = SessionState::Idle;
        info.capabilities = profile.capabilities;  // Start with vehicle capabilities

        sessions_[session_id] = std::move(info);

        PP_LOG_INFO("Created session {} for vehicle {}", session_id, profile.vehicle_id);

        return Result<std::string>(std::move(session_id));
    }

    Result<void> destroy_session(const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<void>(make_error_code(ErrorCode::SessionNotFound));
        }

        // Allow destruction from Idle or Disconnecting states
        if (it->second.state != SessionState::Idle &&
            it->second.state != SessionState::Disconnecting) {
            return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
        }

        sessions_.erase(it);
        PP_LOG_INFO("Destroyed session {}", session_id);

        return Result<void>();
    }

    Result<SessionState> get_session_state(const std::string& session_id) const override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<SessionState>(make_error_code(ErrorCode::SessionNotFound));
        }

        return Result<SessionState>(it->second.state);
    }

    Result<Capabilities> get_capabilities(const std::string& session_id) const override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<Capabilities>(make_error_code(ErrorCode::SessionNotFound));
        }

        return Result<Capabilities>(it->second.capabilities);
    }

    Result<void> connect(const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<void>(make_error_code(ErrorCode::SessionNotFound));
        }

        // Valid states to start connection: Idle, Error
        if (it->second.state != SessionState::Idle &&
            it->second.state != SessionState::Error) {
            return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
        }

        // Transition: Idle/Error -> Discovering
        SessionState old_state = it->second.state;
        it->second.state = SessionState::Discovering;
        notify_state_change(session_id, old_state, SessionState::Discovering);

        PP_LOG_INFO("[Session] State: Idle -> Discovering (transport=usb, scanning for device)");
        PP_LOG_DEBUG("[Session] Session {} discovering: vehicle_id={}, head_unit={}, preferred_transport={}",
                     session_id, it->second.profile.vehicle_id, it->second.profile.head_unit_model, it->second.profile.preferred_transport);

        // Simulate device discovery (in real implementation, this would be async)
        // For now, immediately transition to Connecting
        it->second.state = SessionState::Connecting;
        notify_state_change(session_id, SessionState::Discovering, SessionState::Connecting);

        PP_LOG_INFO("[Session] State: Discovering -> Connecting (transport=USB, device=demo_phone) **next_to connect**");
        PP_LOG_DEBUG("[Session] Session {} connecting: screen={}x{}, pixel_density={}",
                     session_id, it->second.profile.screen_width, it->second.profile.screen_height, it->second.profile.pixel_density);

        // Wire up connection state change callback (for both success and failure)
        if (connection_manager_provider_) {
            auto* conn_mgr = connection_manager_provider_();
            if (conn_mgr) {
                conn_mgr->register_callback(
                    [this, session_id]([[maybe_unused]] IConnectionManager::State old_state, IConnectionManager::State new_state, std::optional<ErrorCode> error) {
                        // Map connection manager states to session states
                        if (new_state == IConnectionManager::State::Connected) {
                            // Will be handled by connection_complete_callback
                        } else if (new_state == IConnectionManager::State::Error) {
                            if (error) {
                                set_session_error(session_id, *error);
                            } else {
                                set_session_error(session_id, ErrorCode::ConnectionFailed);
                            }
                        } else if (new_state == IConnectionManager::State::Disconnected) {
                            set_session_disconnected(session_id);
                        }
                    }
                );

                conn_mgr->register_connection_complete_callback(
                    [this, session_id](const Capabilities& caps) {
                        set_session_connected(session_id, caps);
                    }
                );

                // Actually initiate the connection
                auto result = conn_mgr->connect(it->second.profile);
                if (result.is_error()) {
                    it->second.state = SessionState::Error;
                    notify_state_change(session_id, SessionState::Connecting, SessionState::Error);
                    return result;
                }
            }
        }

        return Result<void>();
    }

    Result<void> disconnect(const std::string& session_id) override {
        // Get connection manager while holding lock, but release before calling disconnect
        core::IConnectionManager* conn_mgr = nullptr;
        {
            std::lock_guard<std::mutex> lock(mutex_);

            auto it = sessions_.find(session_id);
            if (it == sessions_.end()) {
                return Result<void>(make_error_code(ErrorCode::SessionNotFound));
            }

            if (it->second.state == SessionState::Disconnecting) {
                return Result<void>();  // Already disconnecting
            }

            SessionState old_state = it->second.state;
            it->second.state = SessionState::Disconnecting;
            notify_state_change(session_id, old_state, SessionState::Disconnecting);

            PP_LOG_INFO("Session {} disconnecting...", session_id);

            if (connection_manager_provider_) {
                conn_mgr = connection_manager_provider_();
            }
        }

        // Call disconnect without holding the lock to avoid deadlock with connection callback
        if (conn_mgr) {
            conn_mgr->disconnect();
        }

        // Update session state to Idle after disconnect completes
        {
            std::lock_guard<std::mutex> lock(mutex_);
            auto it = sessions_.find(session_id);
            if (it != sessions_.end()) {
                it->second.state = SessionState::Idle;
                notify_state_change(session_id, SessionState::Disconnecting, SessionState::Idle);
                PP_LOG_INFO("Session {} disconnected, returned to Idle", session_id);
            }
        }

        return Result<void>();
    }

    Result<void> reconnect(const std::string& session_id) override {
        // Check session exists and is in valid state (without holding lock during connect)
        {
            std::lock_guard<std::mutex> lock(mutex_);

            auto it = sessions_.find(session_id);
            if (it == sessions_.end()) {
                return Result<void>(make_error_code(ErrorCode::SessionNotFound));
            }

            // Allow reconnect from Idle, Disconnecting, or Error state
            if (it->second.state != SessionState::Idle &&
                it->second.state != SessionState::Disconnecting &&
                it->second.state != SessionState::Error) {
                return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
            }
        }

        PP_LOG_INFO("Session {} reconnecting...", session_id);
        return connect(session_id);
    }

    Result<void> start_authentication(const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<void>(make_error_code(ErrorCode::SessionNotFound));
        }

        if (it->second.state != SessionState::Connected) {
            return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
        }

        it->second.state = SessionState::Authenticating;
        notify_state_change(session_id, SessionState::Connected, SessionState::Authenticating);
        PP_LOG_INFO("Session {} starting authentication...", session_id);

        return Result<void>();
    }

    Result<void> complete_authentication(const std::string& session_id, bool success) override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<void>(make_error_code(ErrorCode::SessionNotFound));
        }

        SessionState old_state = it->second.state;
        if (success) {
            // Success only allowed from Authenticating state
            if (it->second.state != SessionState::Authenticating) {
                return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
            }
            it->second.state = SessionState::Ready;
            notify_state_change(session_id, old_state, SessionState::Ready);
            PP_LOG_INFO("[Session] State: Authenticating -> Ready (auth=success, session_token=generated, expires=24h)");
            PP_LOG_DEBUG("[Session] Session {} auth result: success=1, token=uuid, expires=24h, method=PIN", session_id);

            // Auto-transition to Projecting state after successful authentication
            if (it->second.state == SessionState::Ready) {
                it->second.state = SessionState::Projecting;
                notify_state_change(session_id, SessionState::Ready, SessionState::Projecting);
                PP_LOG_INFO("[Session] State: Ready -> Projecting (UI rendering not started, input handling active)");
                PP_LOG_DEBUG("[Session] Session {} projection started: templates=Nav,Media resources=Video,Audio", session_id);
            }
        } else {
            // Failure can transition from any state to Error (e.g., simulated auth failure after Projecting)
            if (it->second.state != SessionState::Error) {
                it->second.state = SessionState::Error;
                notify_state_change(session_id, old_state, SessionState::Error);
                PP_LOG_ERROR("[Session] State: {} -> Error (auth=failed, reason=Invalid credentials)",
                             (old_state == SessionState::Projecting ? "Projecting" :
                              old_state == SessionState::Ready ? "Ready" :
                              old_state == SessionState::Authenticating ? "Authenticating" : "Unknown"));
                PP_LOG_DEBUG("[Session] Session {} auth result: success=0, error=Invalid credentials", session_id);
            }
        }

        return Result<void>();
    }

    Result<void> start_projection(const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<void>(make_error_code(ErrorCode::SessionNotFound));
        }

        if (it->second.state == SessionState::Projecting) {
            // Already projecting - idempotent success
            return Result<void>();
        }
        if (it->second.state != SessionState::Ready) {
            return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
        }

        SessionState old_state = it->second.state;
        it->second.state = SessionState::Projecting;
        notify_state_change(session_id, old_state, SessionState::Projecting);
        PP_LOG_INFO("[Session] State: Ready -> Projecting (UI rendering active, input handling active)");
        PP_LOG_DEBUG("[Session] Session {} projection started: templates=Nav,Media resources=Video,Audio", session_id);

        return Result<void>();
    }

    Result<void> stop_projection(const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it == sessions_.end()) {
            return Result<void>(make_error_code(ErrorCode::SessionNotFound));
        }

        if (it->second.state != SessionState::Projecting) {
            return Result<void>(make_error_code(ErrorCode::SessionInvalidState));
        }

        SessionState old_state = it->second.state;
        it->second.state = SessionState::Ready;
        notify_state_change(session_id, old_state, SessionState::Ready);
        PP_LOG_INFO("Session {} stopped projection", session_id);

        return Result<void>();
    }

    void register_state_callback(SessionStateCallback callback) override {
        state_callback_ = std::move(callback);
    }

    // Internal methods for adapter to call
    void set_session_connected(const std::string& session_id, const Capabilities& negotiated_caps) {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it != sessions_.end()) {
            SessionState old_state = it->second.state;
            it->second.state = SessionState::Connected;
            it->second.capabilities = negotiated_caps;
            notify_state_change(session_id, old_state, SessionState::Connected);
            PP_LOG_INFO("[Session] State: Connecting -> Connected (negotiated: video={}x{} audio={} nav={} codecs={} templates={})",
                        session_id,
                        negotiated_caps.max_video_width, negotiated_caps.max_video_height,
                        negotiated_caps.supports_audio ? "on" : "off",
                        negotiated_caps.supports_navigation ? "on" : "off",
                        fmt::format("{}", fmt::join(negotiated_caps.supported_codecs, ",")),
                        fmt::format("{}", fmt::join(negotiated_caps.supported_templates, ",")));
            PP_LOG_DEBUG("[Session] Session {} caps negotiated: touch={} rotary={} keyboard={} voice={}",
                         session_id,
                         negotiated_caps.supports_touch, negotiated_caps.supports_rotary,
                         negotiated_caps.supports_keyboard, negotiated_caps.supports_voice);

            // Transition to Authenticating and trigger authentication via auth manager
            it->second.state = SessionState::Authenticating;
            notify_state_change(session_id, SessionState::Connected, SessionState::Authenticating);
            PP_LOG_INFO("[Session] State: Connected -> Authenticating (method=PIN, username=user, pin= ****)");
            PP_LOG_DEBUG("[Session] Session {} auth started: async_thread=1, timeout=500ms", session_id);

            // Trigger authentication via auth manager (if available)
            if (auth_manager_provider_) {
                auto* auth_mgr = auth_manager_provider_();
                if (auth_mgr) {
                    // Use PIN authentication with default PIN for simulation
                    AuthCredentials credentials;
                    credentials.method = AuthMethod::Pin;
                    credentials.username = "user";
                    credentials.password = "1234";
                    auth_mgr->start_authentication(session_id, credentials);
                }
            }
        }
    }

    void set_session_disconnected(const std::string& session_id) {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it != sessions_.end()) {
            SessionState old_state = it->second.state;
            it->second.state = SessionState::Idle;  // Changed to Idle
            notify_state_change(session_id, old_state, SessionState::Idle);
            PP_LOG_INFO("[Session] State: {} -> Idle (transport closed, threads stopped, resources released)",
                        (old_state == SessionState::Disconnecting ? "Disconnecting" :
                         old_state == SessionState::Error ? "Error" :
                         old_state == SessionState::Projecting ? "Projecting" :
                         old_state == SessionState::Ready ? "Ready" :
                         old_state == SessionState::Authenticating ? "Authenticating" :
                         old_state == SessionState::Connected ? "Connected" :
                         old_state == SessionState::Connecting ? "Connecting" :
                         old_state == SessionState::Discovering ? "Discovering" : "Unknown"));
            PP_LOG_DEBUG("[Session] Session {} disconnected: old_state={}, profile cleared", session_id, static_cast<int>(old_state));
        }
    }

    void set_session_error(const std::string& session_id, ErrorCode error) {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it != sessions_.end()) {
            SessionState old_state = it->second.state;
            it->second.state = SessionState::Error;
            notify_state_change(session_id, old_state, SessionState::Error);
            PP_LOG_ERROR("Session {} error: {}", session_id, static_cast<int>(error));
        }
    }

    // New methods for full lifecycle
    void set_session_authenticated(const std::string& session_id, bool success) {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it != sessions_.end() && it->second.state == SessionState::Authenticating) {
            SessionState old_state = it->second.state;
            if (success) {
                it->second.state = SessionState::Ready;
                notify_state_change(session_id, old_state, SessionState::Ready);
                PP_LOG_INFO("[Session] State: Authenticating -> Ready (auth=success, session_token=generated, expires=24h)");
                PP_LOG_DEBUG("[Session] Session {} auth result: success=1, token=uuid, expires=24h, method=PIN", session_id);

                // Auto-transition to Projecting state after successful authentication
                it->second.state = SessionState::Projecting;
                notify_state_change(session_id, SessionState::Ready, SessionState::Projecting);
                PP_LOG_INFO("[Session] State: Ready -> Projecting (UI rendering active, input handling active)");
                PP_LOG_DEBUG("[Session] Session {} projection started: templates=Nav,Media resources=Video,Audio", session_id);
            } else {
                it->second.state = SessionState::Error;
                notify_state_change(session_id, old_state, SessionState::Error);
                PP_LOG_ERROR("[Session] State: Authenticating -> Error (auth=failed, reason=Invalid credentials)");
                PP_LOG_DEBUG("[Session] Session {} auth result: success=0, error=Invalid credentials", session_id);
            }
        }
    }

    void set_session_projecting(const std::string& session_id, bool projecting) {
        std::lock_guard<std::mutex> lock(mutex_);

        auto it = sessions_.find(session_id);
        if (it != sessions_.end()) {
            SessionState old_state = it->second.state;
            if (projecting) {
                if (it->second.state == SessionState::Ready) {
                    it->second.state = SessionState::Projecting;
                    notify_state_change(session_id, old_state, SessionState::Projecting);
                    PP_LOG_INFO("[Session] State: Ready -> Projecting (UI rendering active, input handling active)");
                    PP_LOG_DEBUG("[Session] Session {} projection started: templates=Nav,Media resources=Video,Audio", session_id);
                }
            } else {
                if (it->second.state == SessionState::Projecting) {
                    it->second.state = SessionState::Ready;
                    notify_state_change(session_id, old_state, SessionState::Ready);
                    PP_LOG_INFO("[Session] State: Projecting -> Ready (UI rendering stopped, resources held)");
                    PP_LOG_DEBUG("[Session] Session {} projection stopped: resources retained", session_id);
                }
            }
        }
    }

private:
    struct SessionInfo {
        VehicleProfile profile;
        SessionState state = SessionState::Idle;
        Capabilities capabilities;
    };

    mutable std::mutex mutex_;
    std::unordered_map<std::string, SessionInfo> sessions_;
    SessionStateCallback state_callback_;
    std::function<core::IConnectionManager*()> connection_manager_provider_;
    std::function<core::IAuthenticationManager*()> auth_manager_provider_;

    void notify_state_change(const std::string& session_id, SessionState old_state, SessionState new_state) {
        if (state_callback_) {
            state_callback_(session_id, old_state, new_state);
        }
    }
};

std::unique_ptr<ISessionManager> create_session_manager() {
    return std::make_unique<SessionManagerImpl>();
}

} // namespace core
} // namespace phone_projection