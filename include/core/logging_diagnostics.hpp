/**
 * @file logging_diagnostics.hpp
 * @brief Logging and Diagnostics Manager for Phone Projection Middleware
 *
 * Provides structured logging, diagnostic event collection, performance metrics,
 * and diagnostic data export for analysis.
 */

#pragma once

#include "core/interfaces.hpp"
#include "common/common.hpp"
#include <string>
#include <vector>
#include <functional>
#include <chrono>
#include <map>
#include <memory>
#include <mutex>
#include <queue>
#include <thread>
#include <atomic>
#include <fstream>
#include <nlohmann/json.hpp>

namespace phone_projection {
namespace core {

/** Log entry structure */
struct LogEntry {
    common::LogLevel level;
    std::string module;
    std::string message;
    std::string file;
    int line;
    std::string function;
    std::chrono::system_clock::time_point timestamp;
    std::string session_id;
    std::string thread_id;
    nlohmann::json context;  // Structured context data

    /** Convert to JSON for structured logging */
    nlohmann::json to_json() const {
        nlohmann::json j;
        j["level"] = static_cast<int>(level);
        j["level_str"] = level_to_string(level);
        j["module"] = module;
        j["message"] = message;
        j["file"] = file;
        j["line"] = line;
        j["function"] = function;
        j["timestamp"] = timestamp_to_iso8601(timestamp);
        j["session_id"] = session_id;
        j["thread_id"] = thread_id;
        j["context"] = context;
        return j;
    }

    static std::string level_to_string(common::LogLevel level) {
        switch (level) {
            case common::LogLevel::Trace: return "TRACE";
            case common::LogLevel::Debug: return "DEBUG";
            case common::LogLevel::Info: return "INFO";
            case common::LogLevel::Warn: return "WARN";
            case common::LogLevel::Error: return "ERROR";
            case common::LogLevel::Critical: return "CRITICAL";
            default: return "UNKNOWN";
        }
    }

    static std::string timestamp_to_iso8601(std::chrono::system_clock::time_point tp) {
        auto time_t = std::chrono::system_clock::to_time_t(tp);
        auto ms = std::chrono::duration_cast<std::chrono::milliseconds>(
            tp.time_since_epoch()) % 1000;
        std::stringstream ss;
        std::tm tm_buf;
        #ifdef _WIN32
        gmtime_s(&tm_buf, &time_t);
        #else
        gmtime_r(&time_t, &tm_buf);
        #endif
        ss << std::put_time(&tm_buf, "%Y-%m-%dT%H:%M:%S");
        ss << '.' << std::setfill('0') << std::setw(3) << ms.count() << 'Z';
        return ss.str();
    }
};

/** Diagnostic event types */
enum class DiagnosticEventType {
    SessionStateChange,
    ConnectionEvent,
    ResourceEvent,
    InputEvent,
    RenderEvent,
    AuthenticationEvent,
    ConfigurationEvent,
    ErrorEvent,
    PerformanceMetric,
    CustomEvent
};

/** Diagnostic event structure */
struct DiagnosticEvent {
    DiagnosticEventType type;
    std::string session_id;
    std::string component;
    std::string event_name;
    std::chrono::system_clock::time_point timestamp;
    nlohmann::json data;
    std::chrono::microseconds duration;  // For performance metrics

    nlohmann::json to_json() const {
        nlohmann::json j;
        j["type"] = static_cast<int>(type);
        j["session_id"] = session_id;
        j["component"] = component;
        j["event_name"] = event_name;
        j["timestamp"] = LogEntry::timestamp_to_iso8601(timestamp);
        j["data"] = data;
        if (duration.count() > 0) {
            j["duration_us"] = duration.count();
        }
        return j;
    }
};

/** Performance metrics snapshot */
struct PerformanceMetrics {
    std::chrono::system_clock::time_point timestamp;
    size_t active_sessions = 0;
    size_t total_events_processed = 0;
    size_t events_per_second = 0;
    double avg_event_latency_us = 0.0;
    size_t memory_usage_bytes = 0;
    size_t queue_depth = 0;
    std::map<std::string, size_t> events_by_type;
    std::map<std::string, double> latency_by_component;

    nlohmann::json to_json() const {
        nlohmann::json j;
        j["timestamp"] = LogEntry::timestamp_to_iso8601(timestamp);
        j["active_sessions"] = active_sessions;
        j["total_events_processed"] = total_events_processed;
        j["events_per_second"] = events_per_second;
        j["avg_event_latency_us"] = avg_event_latency_us;
        j["memory_usage_bytes"] = memory_usage_bytes;
        j["queue_depth"] = queue_depth;
        j["events_by_type"] = events_by_type;
        j["latency_by_component"] = latency_by_component;
        return j;
    }
};

/** Log rotation configuration */
struct LogRotationConfig {
    size_t max_file_size_mb = 10;
    size_t max_files = 5;
    std::string log_directory = "./logs";
    bool enable_rotation = true;
};

/** Diagnostic callback */
using DiagnosticCallback = std::function<void(const DiagnosticEvent&)>;

/** Interface for logging and diagnostics management */
class ILoggingDiagnosticsManager {
public:
    virtual ~ILoggingDiagnosticsManager() = default;

    /** Initialize the logging and diagnostics manager */
    virtual Result<void> initialize(const LogRotationConfig& config = {}) = 0;

    /** Shutdown the manager */
    virtual Result<void> shutdown() = 0;

    /** Set log level for a specific module */
    virtual void set_module_level(const std::string& module, common::LogLevel level) = 0;

    /** Get log level for a module */
    virtual common::LogLevel get_module_level(const std::string& module) const = 0;

    /** Log a structured entry */
    virtual void log(const LogEntry& entry) = 0;

    /** Record a diagnostic event */
    virtual void record_diagnostic(const DiagnosticEvent& event) = 0;

    /** Record a performance metric */
    virtual void record_performance_metric(const std::string& component,
                                           const std::string& metric_name,
                                           double value,
                                           const std::string& unit = "") = 0;

    /** Start a timed operation for performance measurement */
    virtual std::unique_ptr<class ITimedOperation> start_timed_operation(
        const std::string& component, const std::string& operation_name) = 0;

    /** Register diagnostic event callback */
    virtual void register_diagnostic_callback(DiagnosticCallback callback) = 0;

    /** Get recent log entries */
    virtual std::vector<LogEntry> get_recent_logs(size_t count = 100,
                                                   const std::string& module = "",
                                                   common::LogLevel min_level = common::LogLevel::Trace) = 0;

    /** Get recent diagnostic events */
    virtual std::vector<DiagnosticEvent> get_recent_diagnostics(size_t count = 100,
                                                                 const std::string& session_id = "") = 0;

    /** Get current performance metrics */
    virtual PerformanceMetrics get_performance_metrics() const = 0;

    /** Export diagnostics to file (JSON format) */
    virtual Result<void> export_diagnostics(const std::string& file_path,
                                             const std::string& session_id = "") = 0;

    /** Export performance metrics to file */
    virtual Result<void> export_performance_metrics(const std::string& file_path) = 0;

    /** Clear all stored logs and diagnostics */
    virtual void clear() = 0;

    /** Get log file path */
    virtual std::string get_log_file_path() const = 0;

    /** Check if manager is initialized */
    virtual bool is_initialized() const = 0;
};

/** Interface for timed operations (RAII) */
class ITimedOperation {
public:
    virtual ~ITimedOperation() = default;

    /** Mark operation as completed successfully */
    virtual void complete() = 0;

    /** Mark operation as failed */
    virtual void fail(const std::string& error_message) = 0;

    /** Add context data to the operation */
    virtual void add_context(const std::string& key, const nlohmann::json& value) = 0;
};

/** Factory function */
std::unique_ptr<ILoggingDiagnosticsManager> create_logging_diagnostics_manager();

} // namespace core
} // namespace phone_projection