class TestedJob
  include Sidekiq::Job

  def perform(value)
  end
end

Sidekiq.testing!(:fake)
TestedJob.perform_async(1)
# @type var jobs: Array[Hash[String, untyped]]
jobs = TestedJob.jobs
# @type var fake: bool
fake = Sidekiq::Testing.fake?
# @type var inline_result: Integer
inline_result = Sidekiq::Testing.inline! { 42 }
TestedJob.drain
Sidekiq::Job.clear_all
# @type var queued: Array[Hash[String, untyped]]
queued = Sidekiq::Queues["default"]
