/**
 * @file auth_manager.hpp
 * @brief Authentication Manager interface for Phone Projection Middleware
 *
 * Handles authentication between vehicle head unit and phone device.
 * Supports multiple authentication methods (PIN, certificate, OAuth, etc.)
 */

#pragma once

#include "core/interfaces.hpp"
#include <string>
#include <vector>
#include <functional>
#include <chrono>
#include <optional>

namespace phone_projection {
namespace core {

/** Authentication method types */
enum class AuthMethod {
    None,           // No authentication (development only)
    Pin,            // PIN-based authentication
    Certificate,    // Certificate-based authentication
    OAuth,          // OAuth/OIDC authentication
    Custom          // Custom authentication method
};

/** Authentication state */
enum class AuthState {
    Unauthenticated,
    Authenticating,
    Authenticated,
    AuthFailed,
    AuthExpired
};

/** Authentication credentials */
struct AuthCredentials {
    AuthMethod method = AuthMethod::None;
    std::string username;        // For PIN/OAuth
    std::string password;        // For PIN/OAuth
    std::string certificate;     // For certificate auth
    std::string private_key;     // For certificate auth
    std::string token;           // For OAuth
    std::string custom_data;     // For custom methods
    std::chrono::milliseconds timeout = std::chrono::seconds(30);
};

/** Authentication result */
struct AuthResult {
    bool success = false;
    AuthState state = AuthState::Unauthenticated;
    std::string session_token;   // Token for subsequent requests
    std::chrono::system_clock::time_point expires_at;
    std::string error_message;
};

/** Authentication event for callbacks */
struct AuthEvent {
    AuthState state;
    std::string session_id;
    std::string message;
    std::chrono::steady_clock::time_point timestamp;
};

/** Interface for authentication management */
class IAuthenticationManager {
public:
    virtual ~IAuthenticationManager() = default;

    /** Authentication callback */
    using AuthCallback = std::function<void(const AuthEvent&)>;

    /** Initialize authentication manager */
    virtual Result<void> initialize() = 0;

    /** Shutdown authentication manager */
    virtual Result<void> shutdown() = 0;

    /** Start authentication for a session */
    virtual Result<void> start_authentication(const std::string& session_id, const AuthCredentials& credentials) = 0;

    /** Verify authentication status */
    virtual Result<AuthResult> verify_authentication(const std::string& session_id) = 0;

    /** Cancel ongoing authentication */
    virtual Result<void> cancel_authentication(const std::string& session_id) = 0;

    /** Get current authentication state */
    virtual Result<AuthState> get_auth_state(const std::string& session_id) const = 0;

    /** Register authentication state change callback */
    virtual void register_auth_callback(AuthCallback callback) = 0;

    /** Set supported authentication methods */
    virtual void set_supported_methods(const std::vector<AuthMethod>& methods) = 0;

    /** Get supported authentication methods */
    virtual std::vector<AuthMethod> get_supported_methods() const = 0;

    /** Simulate authentication result (for testing) */
    virtual Result<void> simulate_auth_result(const std::string& session_id, const AuthResult& result) = 0;
};

/** Factory function */
std::unique_ptr<IAuthenticationManager> create_authentication_manager();

} // namespace core
} // namespace phone_projection