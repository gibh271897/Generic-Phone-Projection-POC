/**
 * @file logging_diagnostics.cpp
 * @brief Logging and Diagnostics Manager implementation
 */

#include "core/logging_diagnostics.hpp"
#include "common/common.hpp"
<<<<<<< HEAD
#include <deque>
#include <fstream>
#include <filesystem>
#include <sstream>
#include <iomanip>
#include <algorithm>
=======
#include <chrono>
#include <fstream>
#include <sstream>
#include <iomanip>
#include <filesystem>
>>>>>>> main

namespace phone_projection {
namespace core {

class TimedOperationImpl : public ITimedOperation {
public:
    TimedOperationImpl(ILoggingDiagnosticsManager* manager,
                       const std::string& component,
                       const std::string& operation_name)
        : manager_(manager), component_(component), operation_name_(operation_name),
<<<<<<< HEAD
          start_time_(std::chrono::high_resolution_clock::now()) {}

    ~TimedOperationImpl() override {
        if (!completed_) {
            complete();
=======
          start_(std::chrono::high_resolution_clock::now()) {}

    ~TimedOperationImpl() override {
        if (!completed_) {
            auto end = std::chrono::high_resolution_clock::now();
            auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end - start_);
            DiagnosticEvent event;
            event.type = DiagnosticEventType::PerformanceMetric;
            event.component = component_;
            event.event_name = operation_name_;
            event.timestamp = std::chrono::system_clock::now();
            event.duration = duration;
            event.data = context_;
            event.data["status"] = "auto_completed";
            manager_->record_diagnostic(event);
>>>>>>> main
        }
    }

    void complete() override {
        if (completed_) return;
<<<<<<< HEAD
        auto end_time = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end_time - start_time_);
=======
        completed_ = true;
        auto end = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end - start_);
>>>>>>> main

        DiagnosticEvent event;
        event.type = DiagnosticEventType::PerformanceMetric;
        event.component = component_;
        event.event_name = operation_name_;
        event.timestamp = std::chrono::system_clock::now();
        event.duration = duration;
        event.data = context_;
<<<<<<< HEAD

        if (manager_) {
            manager_->record_diagnostic(event);
        }

        completed_ = true;
=======
        event.data["status"] = "completed";
        manager_->record_diagnostic(event);

        // Record latency metric
        manager_->record_performance_metric(component_, operation_name_ + "_latency",
                                            static_cast<double>(duration.count()), "us");
>>>>>>> main
    }

    void fail(const std::string& error_message) override {
        if (completed_) return;
<<<<<<< HEAD
        auto end_time = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end_time - start_time_);

        DiagnosticEvent event;
        event.type = DiagnosticEventType::ErrorEvent;
=======
        completed_ = true;
        auto end = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::microseconds>(end - start_);

        DiagnosticEvent event;
        event.type = DiagnosticEventType::PerformanceMetric;
>>>>>>> main
        event.component = component_;
        event.event_name = operation_name_ + "_failed";
        event.timestamp = std::chrono::system_clock::now();
        event.duration = duration;
        event.data = context_;
<<<<<<< HEAD
        event.data["error"] = error_message;

        if (manager_) {
            manager_->record_diagnostic(event);
        }

        completed_ = true;
=======
        event.data["status"] = "failed";
        event.data["error"] = error_message;
        manager_->record_diagnostic(event);

        // Record error metric
        manager_->record_performance_metric(component_, operation_name_ + "_errors",
                                            1.0, "count");
>>>>>>> main
    }

    void add_context(const std::string& key, const nlohmann::json& value) override {
        context_[key] = value;
    }

private:
    ILoggingDiagnosticsManager* manager_;
    std::string component_;
    std::string operation_name_;
<<<<<<< HEAD
    std::chrono::high_resolution_clock::time_point start_time_;
    nlohmann::json context_;
    bool completed_ = false;
=======
    std::chrono::high_resolution_clock::time_point start_;
    bool completed_ = false;
    nlohmann::json context_;
>>>>>>> main
};

class LoggingDiagnosticsManagerImpl : public ILoggingDiagnosticsManager {
public:
    LoggingDiagnosticsManagerImpl() = default;
    ~LoggingDiagnosticsManagerImpl() override {
<<<<<<< HEAD
        if (initialized_) {
            shutdown();
        }
    }

    Result<void> initialize(const LogRotationConfig& config) override {
        std::lock_guard<std::mutex> lock(mutex_);

=======
        shutdown();
    }

    Result<void> initialize(const LogRotationConfig& config) override {
>>>>>>> main
        if (initialized_) {
            return Result<void>(make_error_code(ErrorCode::InternalError));
        }

<<<<<<< HEAD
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
=======
        config_ = config;

        // Create log directory
        if (config_.enable_rotation) {
            std::filesystem::create_directories(config_.log_directory);
            log_file_path_ = config_.log_directory + "/middleware.log";
            log_file_.open(log_file_path_, std::ios::app);
            if (!log_file_.is_open()) {
                PP_LOG_ERROR("Failed to open log file: {}", log_file_path_);
                return Result<void>(make_error_code(ErrorCode::InternalError));
            }
        }

        // Start background worker
        stop_worker_ = false;
        worker_thread_ = std::thread([this] { worker_loop(); });

        initialized_ = true;
        PP_LOG_INFO("Logging diagnostics manager initialized");
>>>>>>> main
        return Result<void>();
    }

    Result<void> shutdown() override {
<<<<<<< HEAD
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
=======
        if (!initialized_) {
            return Result<void>();
        }

        stop_worker_ = true;
        worker_cv_.notify_all();

        if (worker_thread_.joinable()) {
            worker_thread_.join();
        }

        if (log_file_.is_open()) {
            log_file_.close();
        }

        initialized_ = false;
        PP_LOG_INFO("Logging diagnostics manager shut down");
>>>>>>> main
        return Result<void>();
    }

    void set_module_level(const std::string& module, common::LogLevel level) override {
<<<<<<< HEAD
        std::lock_guard<std::mutex> lock(mutex_);
=======
        std::lock_guard<std::mutex> lock(module_levels_mutex_);
>>>>>>> main
        module_levels_[module] = level;
    }

    common::LogLevel get_module_level(const std::string& module) const override {
<<<<<<< HEAD
        std::lock_guard<std::mutex> lock(mutex_);
=======
        std::lock_guard<std::mutex> lock(module_levels_mutex_);
>>>>>>> main
        auto it = module_levels_.find(module);
        if (it != module_levels_.end()) {
            return it->second;
        }
<<<<<<< HEAD
        return global_level_;
=======
        return common::LogLevel::Info;
>>>>>>> main
    }

    void log(const LogEntry& entry) override {
        // Check module log level
        common::LogLevel module_level = get_module_level(entry.module);
<<<<<<< HEAD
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
=======
        if (entry.level < module_level) {
            return;
        }

        // Add to queue for async processing
        {
            std::lock_guard<std::mutex> lock(queue_mutex_);
            log_queue_.push(entry);
            if (log_queue_.size() > MAX_QUEUE_SIZE) {
                log_queue_.pop();  // Drop oldest if queue full
            }
        }
        worker_cv_.notify_one();

        // Also log to console via common logger
        PP_LOG_DEBUG("[{}] {}", entry.module, entry.message);
    }

    void record_diagnostic(const DiagnosticEvent& event) override {
        {
            std::lock_guard<std::mutex> lock(diagnostics_mutex_);
            diagnostics_.push_back(event);
            if (diagnostics_.size() > MAX_DIAGNOSTICS) {
                diagnostics_.erase(diagnostics_.begin());
>>>>>>> main
            }
        }

        // Update metrics
<<<<<<< HEAD
        metrics_.total_events_processed++;
        std::string type_str = std::to_string(static_cast<int>(event.type));
        metrics_.events_by_type[type_str]++;
=======
        {
            std::lock_guard<std::mutex> lock(events_by_type_mutex_);
            total_events_processed_++;
            std::string type_key = std::to_string(static_cast<int>(event.type));
            events_by_type_[type_key]++;
        }

        // Notify callbacks
        {
            std::lock_guard<std::mutex> lock(callbacks_mutex_);
            for (const auto& callback : diagnostic_callbacks_) {
                try {
                    callback(event);
                } catch (const std::exception& e) {
                    PP_LOG_ERROR("Diagnostic callback exception: {}", e.what());
                }
            }
        }
>>>>>>> main
    }

    void record_performance_metric(const std::string& component,
                                   const std::string& metric_name,
                                   double value,
<<<<<<< HEAD
                                   [[maybe_unused]] const std::string& unit) override {
        std::lock_guard<std::mutex> lock(mutex_);

        metrics_.latency_by_component[component + "." + metric_name] = value;
=======
                                   const std::string& unit) override {
        std::lock_guard<std::mutex> lock(metrics_mutex_);
        std::string key = component + "." + metric_name;
        metrics_[key] = {value, unit, std::chrono::system_clock::now()};
>>>>>>> main
    }

    std::unique_ptr<ITimedOperation> start_timed_operation(
        const std::string& component, const std::string& operation_name) override {
        return std::make_unique<TimedOperationImpl>(this, component, operation_name);
    }

    void register_diagnostic_callback(DiagnosticCallback callback) override {
<<<<<<< HEAD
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
=======
        std::lock_guard<std::mutex> lock(callbacks_mutex_);
        diagnostic_callbacks_.push_back(std::move(callback));
    }

    std::vector<LogEntry> get_recent_logs(size_t count,
                                           const std::string& module,
                                           common::LogLevel min_level) override {
        std::vector<LogEntry> result;
        std::lock_guard<std::mutex> lock(queue_mutex_);

        std::queue<LogEntry> temp = log_queue_;
        std::vector<LogEntry> all_logs;
        while (!temp.empty()) {
            all_logs.push_back(temp.front());
            temp.pop();
        }

        // Filter and take most recent
        for (auto it = all_logs.rbegin(); it != all_logs.rend() && result.size() < count; ++it) {
            if ((module.empty() || it->module == module) && it->level >= min_level) {
                result.push_back(*it);
            }
        }

        std::reverse(result.begin(), result.end());
>>>>>>> main
        return result;
    }

    std::vector<DiagnosticEvent> get_recent_diagnostics(size_t count,
                                                         const std::string& session_id) override {
<<<<<<< HEAD
        std::lock_guard<std::mutex> lock(mutex_);

        std::vector<DiagnosticEvent> result;
=======
        std::vector<DiagnosticEvent> result;
        std::lock_guard<std::mutex> lock(diagnostics_mutex_);

>>>>>>> main
        for (auto it = diagnostics_.rbegin(); it != diagnostics_.rend() && result.size() < count; ++it) {
            if (session_id.empty() || it->session_id == session_id) {
                result.push_back(*it);
            }
        }
<<<<<<< HEAD
=======

        std::reverse(result.begin(), result.end());
>>>>>>> main
        return result;
    }

    PerformanceMetrics get_performance_metrics() const override {
<<<<<<< HEAD
        std::lock_guard<std::mutex> lock(mutex_);

        PerformanceMetrics m = metrics_;
        m.timestamp = std::chrono::system_clock::now();
        m.queue_depth = log_queue_.size();
        return m;
=======
        PerformanceMetrics metrics;
        metrics.timestamp = std::chrono::system_clock::now();
        metrics.total_events_processed = total_events_processed_.load();

        std::lock_guard<std::mutex> lock(metrics_mutex_);
        for (const auto& [key, value] : metrics_) {
            metrics.latency_by_component[key] = value.value;
        }

        {
            std::lock_guard<std::mutex> ebtlock(events_by_type_mutex_);
            metrics.events_by_type = events_by_type_;
        }

        // Calculate derived metrics
        metrics.queue_depth = 0;
        {
            std::lock_guard<std::mutex> qlock(queue_mutex_);
            metrics.queue_depth = log_queue_.size();
        }

        return metrics;
>>>>>>> main
    }

    Result<void> export_diagnostics(const std::string& file_path,
                                     const std::string& session_id) override {
<<<<<<< HEAD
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
=======
        std::vector<DiagnosticEvent> events = get_recent_diagnostics(10000, session_id);

        nlohmann::json j;
        j["export_timestamp"] = LogEntry::timestamp_to_iso8601(std::chrono::system_clock::now());
        j["session_filter"] = session_id;
        j["events"] = nlohmann::json::array();

        for (const auto& event : events) {
            j["events"].push_back(event.to_json());
        }

        std::ofstream file(file_path);
        if (!file.is_open()) {
            return Result<void>(make_error_code(ErrorCode::InternalError));
        }

        file << j.dump(2);
        return Result<void>();
    }

    Result<void> export_performance_metrics(const std::string& file_path) override {
        PerformanceMetrics metrics = get_performance_metrics();

        std::ofstream file(file_path);
        if (!file.is_open()) {
            return Result<void>(make_error_code(ErrorCode::InternalError));
        }

        file << metrics.to_json().dump(2);
        return Result<void>();
    }

    void clear() override {
        std::lock_guard<std::mutex> qlock(queue_mutex_);
        while (!log_queue_.empty()) log_queue_.pop();

        std::lock_guard<std::mutex> dlock(diagnostics_mutex_);
        diagnostics_.clear();

        std::lock_guard<std::mutex> mlock(metrics_mutex_);
        metrics_.clear();

        std::lock_guard<std::mutex> ebtlock(events_by_type_mutex_);
        events_by_type_.clear();
        total_events_processed_.store(0);
    }

    std::string get_log_file_path() const override {
>>>>>>> main
        return log_file_path_;
    }

    bool is_initialized() const override {
<<<<<<< HEAD
        std::lock_guard<std::mutex> lock(mutex_);
=======
>>>>>>> main
        return initialized_;
    }

private:
<<<<<<< HEAD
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
=======
    struct MetricValue {
        double value;
        std::string unit;
        std::chrono::system_clock::time_point timestamp;
    };

    static constexpr size_t MAX_QUEUE_SIZE = 10000;
    static constexpr size_t MAX_DIAGNOSTICS = 5000;

    LogRotationConfig config_;
    std::string log_file_path_;
    std::ofstream log_file_;

    std::atomic<bool> initialized_{false};
    std::atomic<bool> stop_worker_{false};

    std::thread worker_thread_;
    std::mutex worker_mutex_;
    std::condition_variable worker_cv_;

    // Log queue for async processing
    mutable std::mutex queue_mutex_;
    std::queue<LogEntry> log_queue_;

    // Diagnostics storage
    mutable std::mutex diagnostics_mutex_;
    std::vector<DiagnosticEvent> diagnostics_;

    // Performance metrics
    mutable std::mutex metrics_mutex_;
    std::map<std::string, MetricValue> metrics_;

    // Module log levels
    mutable std::mutex module_levels_mutex_;
    std::map<std::string, common::LogLevel> module_levels_;

    // Diagnostic callbacks
    mutable std::mutex callbacks_mutex_;
    std::vector<DiagnosticCallback> diagnostic_callbacks_;

    // Metrics tracking
    mutable std::mutex events_by_type_mutex_;
    std::map<std::string, size_t> events_by_type_;
    std::atomic<size_t> total_events_processed_{0};

    void worker_loop() {
        while (!stop_worker_.load()) {
            std::unique_lock<std::mutex> lock(worker_mutex_);
            worker_cv_.wait_for(lock, std::chrono::milliseconds(100),
                                [this] { return stop_worker_.load() || !log_queue_.empty(); });

            if (stop_worker_.load()) break;

            std::vector<LogEntry> batch;
            {
                std::lock_guard<std::mutex> qlock(queue_mutex_);
                while (!log_queue_.empty() && batch.size() < 100) {
                    batch.push_back(log_queue_.front());
                    log_queue_.pop();
                }
            }

            // Write batch to file
            if (log_file_.is_open()) {
                for (const auto& entry : batch) {
                    log_file_ << entry.to_json().dump() << '\n';
                }
                log_file_.flush();
            }
        }

        // Flush remaining
        std::vector<LogEntry> remaining;
        {
            std::lock_guard<std::mutex> qlock(queue_mutex_);
            while (!log_queue_.empty()) {
                remaining.push_back(log_queue_.front());
                log_queue_.pop();
            }
        }

        if (log_file_.is_open()) {
            for (const auto& entry : remaining) {
                log_file_ << entry.to_json().dump() << '\n';
            }
            log_file_.flush();
        }
    }
>>>>>>> main
};

std::unique_ptr<ILoggingDiagnosticsManager> create_logging_diagnostics_manager() {
    return std::make_unique<LoggingDiagnosticsManagerImpl>();
}

} // namespace core
} // namespace phone_projection