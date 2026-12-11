require "sidekiq/throttled"
require "sidekiq/throttled/web"

_version = Sidekiq::Throttled::VERSION

Sidekiq::Throttled.configure do |config|
  config.cooldown_period = 2.0
  config.cooldown_threshold = 50
  config.default_requeue_options = { with: :schedule, to: :low }
  _period = config.cooldown_period
  _threshold = config.cooldown_threshold
  _opts = config.default_requeue_options
  config.reset!
end

_config = Sidekiq::Throttled.config
cooldown = Sidekiq::Throttled.cooldown
if cooldown
  cooldown.notify_throttled("default")
  cooldown.notify_admitted("default")
  _queues = cooldown.queues
end

# @type var set: Sidekiq::Throttled::ExpirableSet[String]
set = Sidekiq::Throttled::ExpirableSet.new(5.0)
set.add("default")
set.each { |el| el.to_s }
_enum = set.each

class SampleThrottledJob
  include Sidekiq::Job
  include Sidekiq::Throttled::Job

  sidekiq_throttle(
    concurrency: { limit: 10, avg_job_duration: 60, lost_job_threshold: 300 },
    threshold: { limit: 100, period: 3600 },
    key_suffix: ->(*_args) { "suffix" },
    observer: ->(strategy, *_args) { strategy.to_s },
    requeue: { with: :schedule, to: :retry_queue }
  )

  def perform(*_args)
  end
end

Sidekiq::Throttled::Registry.add(
  :shared_api,
  concurrency: [{ limit: 5 }],
  threshold: { limit: 50, period: 60 }
)

class SampleAliasedWorker
  include Sidekiq::Job
  include Sidekiq::Throttled::Worker

  sidekiq_throttle_as :shared_api

  def perform
  end
end

strategy = Sidekiq::Throttled::Registry.get(:shared_api)
if strategy
  _dyn = strategy.dynamic?
  _thr = strategy.throttled?("jid-1", "arg1")
  _with = strategy.requeue_with
  _to = strategy.requeue_to
  strategy.finalize!("jid-1", "arg1")
  strategy.reset!

  strategy.concurrency.each do |sub|
    _lim = sub.limit
    _cnt = sub.count
  end
end

Sidekiq::Throttled::Registry.get(:shared_api) { |s| s.dynamic? }
Sidekiq::Throttled::Registry.each { |name, s| [name, s.dynamic?] }
Sidekiq::Throttled::Registry.each_with_static_keys { |name, s| [name, s.dynamic?] }

_is_throttled = Sidekiq::Throttled.throttled?('{"class":"SampleThrottledJob","jid":"abc","args":[1]}')

msg = Sidekiq::Throttled::Message.new({ "class" => "SampleThrottledJob", "jid" => "abc", "args" => [1] })
_jc = msg.job_class
_ja = msg.job_args
_jid = msg.job_id

middleware = Sidekiq::Throttled::Middlewares::Server.new
_res = middleware.call(SampleThrottledJob.new, { "class" => "SampleThrottledJob", "jid" => "abc" }, "default") { :ok }

concurrency = Sidekiq::Throttled::Strategy::Concurrency.new("key", limit: 5)
_c_retry = concurrency.retry_in("jid-1")
_c_count = concurrency.count

threshold = Sidekiq::Throttled::Strategy::Threshold.new("key", limit: 10, period: 60)
_t_period = threshold.period
_t_retry = threshold.retry_in
_t_count = threshold.count

stats = Sidekiq::Throttled::Web::Stats.new(threshold)
_html = stats.to_html
_root = Sidekiq::Throttled::Web::ROOT
_views = Sidekiq::Throttled::Web::VIEWS
