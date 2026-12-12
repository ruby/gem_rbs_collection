require "sentry-ruby"

Sentry.init do |config|
  config.dsn = 'https://examplePublicKey@o0.ingest.sentry.io/0'
  config.breadcrumbs_logger = [:active_support_logger, :http_logger]
  config.traces_sample_rate = 0.5
  config.profiles_sample_rate = 0.1
  config.include_local_variables = false
  config.spotlight = false
  config.enable_backpressure_handling = true
  config.strict_trace_continuation = true
  config.hub_isolation_level = :fiber
  config.org_id = "123"
end

# @type var initialized: bool
initialized = Sentry.initialized?
# @type var cfg: Sentry::Configuration?
cfg = Sentry.configuration

begin
  1 / 0
rescue ZeroDivisionError => exception
  Sentry.capture_exception(exception)
  # @type var captured: bool
  captured = Sentry.exception_captured?(exception)
end

Sentry.capture_message("test message")
Sentry.capture_message("this is not important", level: :info)
Sentry.capture_check_in("nightly-sync", :ok)
Sentry.capture_log("structured log", level: :info)

Sentry.set_tags('page.locale': 'de-at')
Sentry.set_user(email: "jane@example.com")
Sentry.set_user({})
Sentry.add_feature_flag(:new_ui, true)
Sentry.set_attributes({ env: "prod" })
Sentry.set_attribute(:latency, 42, unit: "millisecond")
Sentry.remove_attribute(:latency)
Sentry.add_attachment(filename: "note.txt", bytes: "hi")

# @type var traceparent: String?
traceparent = Sentry.get_traceparent
# @type var baggage: String?
baggage = Sentry.get_baggage
# @type var headers: Hash[String, String]?
headers = Sentry.get_trace_propagation_headers
# @type var meta: String
meta = Sentry.get_trace_propagation_meta
# @type var last_id: String?
last_id = Sentry.last_event_id

Sentry.configure_scope do |scope|
end

Sentry.with_scope do |scope|
end

Sentry.with_session_tracking do
end

Sentry.with_exception_captured do
end

Sentry.with_child_span(op: "task") do |span|
end

Sentry.close
