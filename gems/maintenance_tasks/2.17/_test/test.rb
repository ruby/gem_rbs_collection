require "maintenance_tasks"

module Maintenance
  class UpdatePostsTask < MaintenanceTasks::Task
    attribute :title, :string
    attribute :dry_run, :boolean, default: false
    validates :title, presence: true

    collection_batch_size 500

    throttle_on(backoff: 1.minute) { Post.count > 1_000_000 }
    throttle_on(backoff: -> { 10.seconds }) { false }

    after_start { metadata }
    after_complete :notify
    after_pause :notify
    after_interrupt :notify
    after_cancel :notify
    after_error { errors.full_messages }

    def collection
      Post.all
    end

    def count
      collection.count
    end

    def process(post)
      post.touch
    end

    def notify
    end
  end

  class CleanupTask < MaintenanceTasks::Task
    no_collection

    def process
      Post.delete_all
    end
  end

  # Tasks without their own RBS: `process` takes an item, or nothing with `no_collection`.
  class UndeclaredItemTask < MaintenanceTasks::Task
    def process(item)
      item
    end
  end

  class UndeclaredNoCollectionTask < MaintenanceTasks::Task
    no_collection

    def process
    end
  end
end

MaintenanceTasks.job = "MaintenanceTaskJob"
MaintenanceTasks.metadata = -> { { user: "admin" } }

task = MaintenanceTasks::Runner.run(
  name: "Maintenance::UpdatePostsTask",
  arguments: { "title" => "hello" },
  metadata: { user: "admin" }
) { |run| run.task_name }
task.name

unless MaintenanceTasks::Run.active.exists?(task_name: "Maintenance::CleanupTask")
  MaintenanceTasks::Runner.run(name: "Maintenance::CleanupTask")
end

run = MaintenanceTasks::Run.where(task_name: "Maintenance::CleanupTask").order(:id).last
if run
  run.status.to_sym
  run.metadata = { "result" => "ok" }
  run.save!
end

MaintenanceTasks::Run.completed.each { |completed| completed.task_name }
