require "good_job"

GoodJob::VERSION.upcase
GoodJob::GEM_VERSION.to_s

GoodJob.active_record_parent_class = "ApplicationRecord"
GoodJob.active_record_parent_class
GoodJob.logger = nil
GoodJob.logger
GoodJob.preserve_job_records = true
GoodJob.preserve_job_records = :on_unhandled_error
GoodJob.preserve_job_records = ->(_job, _ex, _event) { true }
GoodJob.retry_on_unhandled_error = false
GoodJob.handled_exceptions = [StandardError, NotImplementedError]
GoodJob.handled_exception_classes.first
GoodJob.on_thread_error = ->(_ex) { nil }
GoodJob.configure_active_record { nil }
GoodJob.before_supervisor_fork { nil }
GoodJob.before_subprocess_boot { nil }
GoodJob.clear_lifecycle_hooks

GoodJob.shutdown?
GoodJob.shutdown(timeout: 5)
GoodJob.restart(timeout: 5)
GoodJob.prune
GoodJob.perform_inline("*", limit: 10)
GoodJob.cleanup_preserved_jobs(older_than: 86_400, in_batches_of: 500, include_discarded: true) + 1
GoodJob.migrated?
GoodJob.cli?
GoodJob.current_thread_running?
GoodJob.current_thread_shutting_down?
GoodJob.pause(queue: "default")
GoodJob.unpause(queue: "default", label: "batch")
GoodJob.paused?(queue: "default")
GoodJob.paused(:queues)
GoodJob.deprecator

config = GoodJob::Configuration.new(
  {
    execution_mode: :inline,
    threads: 4,
    queues: "default:2;mailers:1",
    poll_interval: 5,
    enable_cron: true,
    cron: {
      example: {
        cron: "*/5 * * * *",
        class: "SampleConcurrentJob",
        description: "Runs every 5 minutes"
      }
    },
    shutdown_timeout: 10,
    queue_select_limit: 500,
    enable_listen_notify: true,
    enable_pauses: true
  }
)
config.validate!
config.valid?
config.errors.full_messages
config.execution_mode.to_sym
config.threads + 1
config.max_threads + 1
config.subprocesses + 1
config.cluster?
config.subprocess_configs.size
config.flattened_queue_string.upcase
config.queue_string.upcase
config.poll_interval + 1
config.max_cache + 1
config.shutdown_timeout.round
config.enable_cron?
config.cron.keys
config.cron_entries.first&.key
config.cron_graceful_restart_period
config.queue_select_limit + 1
config.idle_timeout&.+(1)
config.cleanup_discarded_jobs?
config.cleanup_preserved_jobs_before_seconds_ago + 1
config.cleanup_discarded_jobs_before_seconds_ago&.+(1)
config.cleanup_interval_jobs
config.cleanup_interval_seconds
config.daemonize?
config.pidfile.to_s
config.probe_port&.+(1)
config.probe_handler&.to_sym
config.enable_listen_notify
config.dashboard_default_locale.to_sym
config.dashboard_live_poll_enabled
config.enqueue_after_transaction_commit
config.enable_pauses
config.lock_strategy&.to_sym
config.in_webserver?
config.lower_thread_priority
config.advisory_lock_heartbeat
config.dequeue_query_sort.to_sym
config.prepare_for_sharing

GoodJob.configuration = config
GoodJob.configuration.queue_string

capsule = GoodJob::Capsule.new(configuration: config)
capsule.start
capsule.running?
capsule.shutdown?
capsule.idle?(10)
capsule.create_thread({ queue_name: "default" })
capsule.process_id.upcase
capsule.lower_thread_priority = true
capsule.configuration.threads
capsule.restart(timeout: 5)
capsule.shutdown(timeout: 5)

GoodJob.capsule = capsule
GoodJob.capsule.running?

adapter = ActiveJob::QueueAdapters::GoodJobAdapter.new(execution_mode: :inline)
adapter.execution_mode&.to_sym
adapter.execute_async?
adapter.execute_externally?
adapter.execute_inline?
adapter.enqueue_after_transaction_commit?
adapter.stopping?
adapter.async_started?
adapter.start_async
adapter.shutdown(timeout: 5)

class SampleConcurrentJob < ActiveJob::Base
  include GoodJob::ActiveJobExtensions::Concurrency
  include GoodJob::ActiveJobExtensions::Batches
  include GoodJob::ActiveJobExtensions::InterruptErrors
  include GoodJob::ActiveJobExtensions::NotifyOptions

  self.good_job_labels = ["important"]
  self.good_job_notify = true

  good_job_control_concurrency_with(
    total_limit: 1,
    enqueue_limit: 1,
    perform_limit: 1,
    key: -> { "key" }
  )

  good_job_concurrency_rule(
    label: "important",
    apply_label: true,
    perform_limit: 2,
    enqueue_throttle: [10, 60]
  )

  def perform(*_args)
    batch&.id
    batch?
    good_job_labels.first&.upcase
    good_job_concurrency_key
    good_job_enqueue_concurrency_controlled?
  end
end

batch = GoodJob::Batch.new(description: "Test batch", on_finish: "SampleConcurrentJob", on_success: "SampleConcurrentJob", on_discard: "SampleConcurrentJob")
batch.description = "Updated batch"
batch.properties[:foo] = "bar"
batch.enqueue { SampleConcurrentJob.perform_later }
batch.add { SampleConcurrentJob.perform_later }
batch.retry
batch.enqueued?
batch.finished?
batch.succeeded?
batch.discarded?
batch.jobs_finished?
batch.active_jobs.size
batch.callback_active_jobs.size

enqueued_batch = GoodJob::Batch.enqueue(description: "Bulk") { SampleConcurrentJob.perform_later }
enqueued_batch.id&.upcase
GoodJob::Batch.find("uuid").persisted?
GoodJob::Batch.where(id: ["uuid"]).first&.description
GoodJob::Batch.within_thread(batch_id: "uuid") { "ok" }.upcase

batch_record = GoodJob::BatchRecord.succeeded.finished.not_discarded.first
if batch_record
  batch_record.to_batch.description
  batch_record.succeeded?
  batch_record.discarded?
  batch_record.finished?
  batch_record.enqueued?
  batch_record.jobs.queued.count
end

GoodJob::Bulk.enqueue { SampleConcurrentJob.perform_later }
GoodJob::Bulk.capture { SampleConcurrentJob.perform_later }

job = GoodJob::Job.queued.unfinished.priority_ordered.labeled("important").first
if job
  job.status.to_sym
  job.running?
  job.finished?
  job.discarded?
  job.succeeded?
  job.executable?
  job.number + 1
  job.queue_latency&.round
  job.runtime_latency&.round
  job.retry_job
  job.discard_job("discarded in test")
  job.force_discard_job("force discarded")
  job.reschedule_job(Time.now)
  job.destroy_job
  job.executions.finished.each { |exec| exec.status.to_sym }
end

GoodJob::Job.discarded.job_class("SampleConcurrentJob").queue_string("default").first&.display_name

execution = GoodJob::Execution.finished.first
if execution
  execution.status.to_sym
  execution.number + 1
  execution.filtered_error_backtrace.size
end

GoodJob::CurrentThread.within do |ct|
  ct.cron_key = "example"
  ct.active_job_id&.upcase
  ct.process_id + 1
  ct.thread_name.upcase
end

entry = GoodJob::CronEntry.new(key: :example, cron: "* * * * *", class: "SampleConcurrentJob")
entry.key&.to_sym
entry.enabled?
entry.display_schedule

GoodJob::Process.active.first&.locked_jobs
GoodJob::Setting.paused(:queues)

begin
  raise GoodJob::InterruptError, "interrupted"
rescue GoodJob::InterruptError => e
  e.message
end
