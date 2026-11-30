/**
 * @file logging_diagnostics.cpp
 * @brief Logging and Diagnostics Manager implementation
 */

#include "core/logging_diagnostics.hpp"
#include "common/common.hpp"
#include <deque>
#include <fstream>
#include <filesystem>
#include <sstream>
#include <iomanip>
#include <algorithm>

namespace phone_projection {
namespace core {

class TimedOperationImpl : public ITimedOperation {
public:
    TimedOperationImpl(ILoggingDiagnosticsManager* manager,
                       const std::string& component,
                       const std::string& operation_name)
        : manager_(manager), component_(component), operation_name_(operation_name),
          start_time_(std::chrono::high_resolution_clock::now()) {}

    ~TimedOperationImpl() override {
        if (!completed_) {
            complete();
        }
    }

    void complete() override {
        if (completed_) return;
        auto end_time = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end_time - start_time_);

        DiagnosticEvent event;
        event.type = DiagnosticEventType::PerformanceMetric;
        event.component = component_;
        event.event_name = operation_name_;
        event.timestamp = std::chrono::system_clock::now();
        event.duration = duration;
        event.data = context_;

        if (manager_) {
            manager_->record_diagnostic(event);
        }

        completed_ = true;
    }

    void fail(const std::string& error_message) override {
        if (completed_) return;
        auto end_time = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end_time - start_time_);

        DiagnosticEvent event;
        event.type = DiagnosticEventType::ErrorEvent;
        event.component = component_;
        event.event_name = operation_name_ + "_failed";
        event.timestamp = std::chrono::system_clock::now();
        event.duration = duration;
        event.data = context_;
        event.data["error"] = error_message;

        if (manager_) {
            manager_->record_diagnostic(event);
        }

        completed_ = true;
    }

    void add_context(const std::string& key, const nlohmann::json& value) override {
        context_[key] = value;
    }

private:
    ILoggingDiagnosticsManager* manager_;
    std::string component_;
    std::string operation_name_;
    std::chrono::high_resolution_clock::time_point start_time_;
    nlohmann::json context_;
    bool completed_ = false;
};

class LoggingDiagnosticsManagerImpl : public ILoggingDiagnosticsManager {
public:
    LoggingDiagnosticsManagerImpl() = default;
    ~LoggingDiagnosticsManagerImpl() override {
        if (initialized_) {
            shutdown();
        }
    }

    Result<void> initialize(const LogRotationConfig& config) override {
        std::lock_guard<std::mutex> lock(mutex_);

        if (initialized_) {
            return Result<void>(make_error_code(ErrorCode::InternalError));
        }

        rotation_config_ = config;

        // Create log directory if it doesn't exist
        if (rotation_config_.enable_rotation) {
            std::filesystem::create_directories(rotation_config_.log_directory);
            log_file_path_ = rotation_config_.log_directory + "/middleware.log";
            open_log_file();
        }

        // Start background worker for async logging
        stop_worker_ = false;
        worker_thread_ = std::thread(&LoggingDiagnosticsManagerImpl::worker_loop, this);

        // Start metrics collection
        start_metrics_collection();

        initialized_ = true;
        PP_LOG_INFO("Logging and Diagnostics Manager initialized");
        return Result<void>();
    }

    Result<void> shutdown() override {
        // Signal threads to stop
        {
            std::lock_guard<std::mutex> lock(mutex_);
            if (!initialized_) {
                return Result<void>();
            }
            stop_worker_ = true;
            stop_metrics_ = true;
            cv_.notify_all();
        }

        // Join threads OUTSIDE the lock to avoid deadlock
        if (worker_thread_.joinable()) {
            worker_thread_.join();
        }
        if (metrics_thread_.joinable()) {
            metrics_thread_.join();
        }

        // Close file with lock
        {
            std::lock_guard<std::mutex> lock(mutex_);
            close_log_file();
            initialized_ = false;
        }

        PP_LOG_INFO("Logging and Diagnostics Manager shut down");
        return Result<void>();
    }

    void set_module_level(const std::string& module, common::LogLevel level) override {
        std::lock_guard<std::mutex> lock(mutex_);
        module_levels_[module] = level;
    }

    common::LogLevel get_module_level(const std::string& module) const override {
        std::lock_guard<std::mutex> lock(mutex_);
        auto it = module_levels_.find(module);
        if (it != module_levels_.end()) {
            return it->second;
        }
        return global_level_;
    }

    void log(const LogEntry& entry) override {
        // Check module log level
        common::LogLevel module_level = get_module_level(entry.module);
        if (entry.level < module_level && entry.level < global_level_) {
            return;
        }

        // Push to async queue (wrap in LogQueueItem)
        LogQueueItem item;
        item.entry = entry;
        log_queue_.push(std::move(item));
        cv_.notify_one();
    }

    void record_diagnostic(const DiagnosticEvent& event) override {
        std::lock_guard<std::mutex> lock(mutex_);

        diagnostics_.push_back(event);
        if (diagnostics_.size() > max_diagnostics_) {
            diagnostics_.pop_front();
        }

        // Notify callbacks
        for (const auto& callback : diagnostic_callbacks_) {
            try {
                callback(event);
            } catch (...) {
                // Ignore callback errors
            }
        }

        // Update metrics
        metrics_.total_events_processed++;
        std::string type_str = std::to_string(static_cast<int>(event.type));
        metrics_.events_by_type[type_str]++;
    }

    void record_performance_metric(const std::string& component,
                                   const std::string& metric_name,
                                   double value,
                                   [[maybe_unused]] const std::string& unit) override {
        std::lock_guard<std::mutex> lock(mutex_);

        metrics_.latency_by_component[component + "." + metric_name] = value;
    }

    std::unique_ptr<ITimedOperation> start_timed_operation(
        const std::string& component, const std::string& operation_name) override {
        return std::make_unique<TimedOperationImpl>(this, component, operation_name);
    }

    void register_diagnostic_callback(DiagnosticCallback callback) override {
        std::lock_guard<std::mutex> lock(mutex_);
        diagnostic_callbacks_.push_back(std::move(callback));
    }

    std::vector<LogEntry> get_recent_logs([[maybe_unused]] size_t count,
                                          [[maybe_unused]] const std::string& module,
                                          [[maybe_unused]] common::LogLevel min_level) override {
        std::lock_guard<std::mutex> lock(mutex_);

        std::vector<LogEntry> result;
        // Note: This is a simplified implementation - in production you'd want
        // a more efficient ring buffer or persistent storage for log retrieval
        return result;
    }

    std::vector<DiagnosticEvent> get_recent_diagnostics(size_t count,
                                                         const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        std::vector<DiagnosticEvent> result;
        for (auto it = diagnostics_.rbegin(); it != diagnostics_.rend() && result.size() < count; ++it) {
            if (session_id.empty() || it->session_id == session_id) {
                result.push_back(*it);
            }
        }
        return result;
    }

    PerformanceMetrics get_performance_metrics() const override {
        std::lock_guard<std::mutex> lock(mutex_);

        PerformanceMetrics m = metrics_;
        m.timestamp = std::chrono::system_clock::now();
        m.queue_depth = log_queue_.size();
        return m;
    }

    Result<void> export_diagnostics(const std::string& file_path,
                                     const std::string& session_id) override {
        std::lock_guard<std::mutex> lock(mutex_);

        nlohmann::json export_data;
        export_data["export_timestamp"] = LogEntry::timestamp_to_iso8601(std::chrono::system_clock::now());
        export_data["session_filter"] = session_id;

        nlohmann::json events_array = nlohmann::json::array();
        for (const auto& event : diagnostics_) {
            if (session_id.empty() || event.session_id == session_id) {
                events_array.push_back(event.to_json());
            }
        }
        export_data["events"] = events_array;

        try {
            std::ofstream file(file_path);
            file << export_data.dump(2);
            return Result<void>();
        } catch ([[maybe_unused]] const std::exception& e) {
            return Result<void>(make_error_code(ErrorCode::InternalError));
        }
    }

    Result<void> export_performance_metrics(const std::string& file_path) override {
        std::lock_guard<std::mutex> lock(mutex_);

        try {
            std::ofstream file(file_path);
            file << metrics_.to_json().dump(2);
            return Result<void>();
        } catch ([[maybe_unused]] const std::exception& e) {
            return Result<void>(make_error_code(ErrorCode::InternalError));
        }
    }

    void clear() override {
        std::lock_guard<std::mutex> lock(mutex_);
        diagnostics_.clear();
        metrics_ = PerformanceMetrics{};
    }

    std::string get_log_file_path() const override {
        std::lock_guard<std::mutex> lock(mutex_);
        return log_file_path_;
    }

    bool is_initialized() const override {
        std::lock_guard<std::mutex> lock(mutex_);
        return initialized_;
    }

private:
    struct LogQueueItem {
        LogEntry entry;
    };

    mutable std::mutex mutex_;
    LogRotationConfig rotation_config_;
    std::string log_file_path_;
    std::ofstream log_file_;

    // Async log queue
    std::queue<LogQueueItem> log_queue_;
    std::condition_variable cv_;
    std::thread worker_thread_;
    std::atomic<bool> stop_worker_{false};

    // Diagnostics storage
    std::deque<DiagnosticEvent> diagnostics_;
    size_t max_diagnostics_ = 10000;
    std::vector<DiagnosticCallback> diagnostic_callbacks_;

    // Performance metrics
    PerformanceMetrics metrics_;
    std::thread metrics_thread_;
    std::atomic<bool> stop_metrics_{false};

    // Log levels
    common::LogLevel global_level_ = common::LogLevel::Info;
    std::map<std::string, common::LogLevel> module_levels_;

    bool initialized_ = false;

    void open_log_file() {
        if (rotation_config_.enable_rotation) {
            log_file_.open(log_file_path_, std::ios::app);
        }
    }

    void close_log_file() {
        if (log_file_.is_open()) {
            log_file_.close();
        }
    }

    void rotate_log_file() {
        if (!rotation_config_.enable_rotation || !log_file_.is_open()) {
            return;
        }

        // Check file size
        log_file_.flush();
        auto size = std::filesystem::file_size(log_file_path_);
        if (size < rotation_config_.max_file_size_mb * 1024 * 1024) {
            return;
        }

        // Rotate files
        close_log_file();
        for (int i = static_cast<int>(rotation_config_.max_files) - 1; i >= 1; --i) {
            std::string old_path = log_file_path_ + "." + std::to_string(i);
            std::string new_path = log_file_path_ + "." + std::to_string(i + 1);
            if (std::filesystem::exists(old_path)) {
                if (i == static_cast<int>(rotation_config_.max_files) - 1) {
                    std::filesystem::remove(old_path);  // Remove oldest
                } else {
                    std::filesystem::rename(old_path, new_path);
                }
            }
        }
        std::filesystem::rename(log_file_path_, log_file_path_ + ".1");
        open_log_file();
    }

    void worker_loop() {
        while (!stop_worker_) {
            LogQueueItem item;
            {
                std::unique_lock<std::mutex> lock(mutex_);
                cv_.wait_for(lock, std::chrono::milliseconds(100), [this] {
                    return stop_worker_ || !log_queue_.empty();
                });

                if (stop_worker_ && log_queue_.empty()) {
                    break;
                }

                if (log_queue_.empty()) {
                    continue;
                }

                item = std::move(log_queue_.front());
                log_queue_.pop();
            }

            // Format and write log entry
            std::string formatted = format_log_entry(item.entry);

            // Write to console
            fmt::print("{}\n", formatted);

            // Write to file
            {
                std::lock_guard<std::mutex> lock(mutex_);
                if (log_file_.is_open()) {
                    log_file_ << formatted << '\n';
                    log_file_.flush();
                    rotate_log_file();
                }
            }
        }
    }

    std::string format_log_entry(const LogEntry& entry) {
        auto time_t = std::chrono::system_clock::to_time_t(entry.timestamp);
        auto ms = std::chrono::duration_cast<std::chrono::milliseconds>(
            entry.timestamp.time_since_epoch()) % 1000;

        std::stringstream ss;
        std::tm tm_buf;
        #ifdef _WIN32
        localtime_s(&tm_buf, &time_t);
        #else
        localtime_r(&time_t, &tm_buf);
        #endif
        ss << std::put_time(&tm_buf, "%Y-%m-%d %H:%M:%S");
        ss << '.' << std::setfill('0') << std::setw(3) << ms.count();
        ss << " [" << LogEntry::level_to_string(entry.level) << "]";
        ss << " [" << entry.module << "]";
        if (!entry.session_id.empty()) {
            ss << " [session:" << entry.session_id.substr(0, 8) << "]";
        }
        ss << " " << entry.message;

        // Add context if present
        if (!entry.context.empty()) {
            ss << " | ctx: " << entry.context.dump();
        }

        return ss.str();
    }

    void start_metrics_collection() {
        stop_metrics_ = false;
        metrics_thread_ = std::thread([this]() {
            auto last_time = std::chrono::steady_clock::now();
            size_t last_count = 0;

            while (!stop_metrics_) {
                std::this_thread::sleep_for(std::chrono::seconds(1));

                if (stop_metrics_) break;

                std::lock_guard<std::mutex> lock(mutex_);

                auto now = std::chrono::steady_clock::now();
                auto elapsed = std::chrono::duration_cast<std::chrono::seconds>(now - last_time).count();
                if (elapsed > 0) {
                    size_t current_count = metrics_.total_events_processed;
                    metrics_.events_per_second = (current_count - last_count) / elapsed;
                    last_count = current_count;
                    last_time = now;
                }

                // Update memory usage (approximate)
                metrics_.memory_usage_bytes = diagnostics_.size() * sizeof(DiagnosticEvent) +
                                               log_queue_.size() * sizeof(LogQueueItem);
            }
        });
    }
};

std::unique_ptr<ILoggingDiagnosticsManager> create_logging_diagnostics_manager() {
    return std::make_unique<LoggingDiagnosticsManagerImpl>();
}

} // namespace core
} // namespace phone_projection