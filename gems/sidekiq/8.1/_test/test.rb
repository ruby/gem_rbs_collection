require "sidekiq"
require "sidekiq/api"

class TypedJob
  include Sidekiq::Job
  sidekiq_options queue: "typed", retry: 3

  sidekiq_retry_in do |count, _exception, _job|
    count > 2 ? :kill : 10 * (count + 1)
  end

  sidekiq_retries_exhausted do |job, ex|
    Sidekiq.logger.warn("#{job["class"]} failed: #{ex.message}")
  end

  def perform(name, count)
    logger.info("#{jid} #{name} #{count}")
  end
end

class TypedMiddleware
  include Sidekiq::ServerMiddleware

  def call(_job, _msg, _queue)
    yield
  end
end

Sidekiq.configure_client do |config|
  config.redis = { url: "redis://localhost:6379/0" }
  config.client_middleware do |chain|
    chain.add TypedMiddleware
  end
  # @type var concurrency: Integer
  concurrency = config.concurrency
  # @type var capsule: Sidekiq::Capsule
  capsule = config.capsule(:single) { |cap| cap.concurrency = 1 }
  # @type var queues: Array[String]
  queues = capsule.queues
end

# @type var config: Sidekiq::Config
config = Sidekiq.default_configuration
# @type var logger: ::Logger
logger = Sidekiq.logger
# @type var info: Hash[String, String]
info = config.redis_info
# @type var pool: ConnectionPool[Sidekiq::RedisClientAdapter::CompatClient]
pool = Sidekiq.redis_pool
# @type var redis_config: RedisClient::Config | RedisClient::SentinelConfig
redis_config = Sidekiq.redis { |conn| conn.config }

# @type var jid: String?
jid = TypedJob.perform_async("bob", 5)
# @type var scheduled_jid: String?
scheduled_jid = TypedJob.perform_in(300, "bob", 5)
# @type var set_jid: (String | bool)?
set_jid = TypedJob.set(queue: :critical).perform_async("bob", 5)
# @type var jids: Array[String?]
jids = TypedJob.perform_bulk([["a", 1], ["b", 2]], batch_size: 100)
# @type var ran: bool?
ran = TypedJob.perform_inline("bob", 5)
# @type var pushed: String?
pushed = Sidekiq::Client.push("class" => TypedJob, "args" => ["bob", 5])
# @type var via: String?
via = Sidekiq::Client.via(pool) { TypedJob.perform_async("bob", 5) }
# @type var chain: Sidekiq::Middleware::Chain
chain = config.server_middleware
# @type var present: bool
present = chain.exists?(TypedMiddleware)

# @type var stats: Sidekiq::Stats
stats = Sidekiq::Stats.new
# @type var processed: Integer
processed = stats.processed
# @type var latency: Float
latency = stats.default_queue_latency
# @type var summaries: Array[Sidekiq::Stats::QueueSummary]
summaries = stats.queue_summaries

queue = Sidekiq::Queue.new("typed")
queue.each do |job|
  # @type var klass: String?
  klass = job.klass
  # @type var args: Array[untyped]
  args = job.args
end
# @type var record: Sidekiq::JobRecord?
record = queue.find_job("abc")

# @type var entry: Sidekiq::SortedEntry?
entry = Sidekiq::ScheduledSet.new.find_job("abc")
# @type var at: Time?
at = entry&.at
Sidekiq::RetrySet.new.each { |retry_entry| retry_entry.retry }
# @type var killed: bool
killed = Sidekiq::DeadSet.new.kill(Sidekiq.dump_json({ "class" => "TypedJob", "args" => [1] }), notify_failure: false)

Sidekiq::ProcessSet.new.each do |process|
  # @type var identity: String
  identity = process.identity
end
Sidekiq::WorkSet.new.each do |process_id, thread_id, work|
  # @type var run_at: Time
  run_at = work.run_at
end
