require "asana"

client = Asana::Client.new do |c|
  c.authentication :access_token, "personal-access-token"
  c.default_headers "asana-enable" => "new_user_task_lists"
end

workspace = client.workspaces.find_all.first
workspace_gid = workspace&.gid || "1"
workspace&.name&.upcase

me = client.users.me
me.gid.length

project = client.projects.find_by_id("2", options: { fields: ["name", "due_date"] })
project.due_date&.length
client.projects.find_all(workspace: workspace_gid, archived: false).map(&:gid)

sections = client.sections.get_sections_for_project(project_gid: project.gid)
sections.each do |section|
  section.name&.strip
  client.tasks.get_tasks(section: section.gid, per_page: 100, options: { fields: ["name", "completed"] }).each do |task|
    task.completed
  end
end

task = client.tasks.find_by_id("3")
task.name&.strip
task.assignee&.fetch("gid")
task.memberships&.each { |membership| membership["section"] }
task.custom_fields&.size
task.custom_fields&.each do |custom_field|
  custom_field["name"]&.upcase
  custom_field["display_value"]&.upcase
  custom_field["enum_value"]&.fetch("name")&.upcase
  custom_field["multi_enum_values"]&.map { |option| option["gid"] }
  custom_field["number_value"]&.round
end
task_data = task.to_h
task_data["gid"].length
task_data["name"]&.upcase
task_data["completed"]
task_data["custom_fields"]&.first&.fetch("resource_subtype")
project.custom_fields&.map { |custom_field| custom_field["gid"] }
task.subtasks(per_page: 50).each { |subtask| subtask.gid }
task.dependencies.to_a.size
task.stories.each { |story| story.created_at }
task.tags.map(&:name)
task.projects(per_page: 10).first&.gid
task.dependents.size
task.start_at&.length
task.assignee_section&.gid
task.assignee_section&.name&.upcase
task.permalink_url.length
task.add_project(project: project.gid, section: sections.first&.gid)
project.completed_by&.gid
project.tasks(per_page: 50, options: { fields: ["name"] }).first&.name
Asana::Resources::Task.find_by_tag(client, tag: "6").to_a
client.portfolios.find_by_id("5").custom_field_settings.map(&:is_important)
task.update(completed: true).completed
task.attach(filename: "notes.txt", mime: "text/plain", io: StringIO.new("hello")).name

new_task = Asana::Resources::Task.create(client, workspace: workspace_gid, name: "Write RBS")
client.tasks.update_task(task_gid: new_task.gid, name: "Write more RBS")
client.tasks.add_project_for_task(task_gid: new_task.gid, project: project.gid)
client.sections.add_task_for_section(section_gid: "4", task: new_task.gid)
client.tasks.get_subtasks_for_task(task_gid: new_task.gid).first&.gid
client.tasks.search_tasks_for_workspace(workspace_gid: workspace_gid, text: "RBS", completed: false).to_a

tags = client.tags.get_tags_for_workspace(workspace_gid: workspace_gid)
tags.select { |tag| tag.name == "urgent" }.each { |tag| tag.get_tasks_with_tag.size }

list = client.user_task_lists.get_user_task_list_for_user(user_gid: "me", workspace: workspace_gid)
client.tasks.find_all(user_task_list: list.gid, completed_since: "now").next_page

portfolio = client.portfolios.find_by_id("5")
client.portfolios.get_items_for_portfolio(portfolio_gid: portfolio.gid).map(&:name)

client.custom_fields.get_custom_fields_for_workspace(workspace_gid: workspace_gid).map(&:type)
client.attachments.find_by_task(task: new_task.gid).each { |attachment| attachment.view_url }
client.webhooks.get_all(workspace: workspace_gid).each { |webhook| webhook.active }

response = client.get("/users/me")
response.body["data"]

begin
  client.tasks.find_by_id("missing")
rescue Asana::Errors::NotFound => e
  e.response&.status
rescue Asana::Errors::RateLimitEnforced => e
  e.retry_after_seconds + 1
end

# Resource data as records
task_data["assignee"]&.fetch("gid")
task_data["memberships"]&.each { |membership| membership["section"]&.fetch("name", nil) }
task_data["external"]&.[]("data")
task_data["likes"]&.map { |like| like["user"]&.[]("name") }
task.memberships&.first&.[]("project")&.fetch("gid")
task.external&.[]("gid")
task.likes&.size
task.workspace&.[]("name")

project_data = project.to_h
project_data["current_status"]&.[]("color")
project_data["team"]&.fetch("gid")
project_data["custom_field_settings"]&.map { |setting| setting["custom_field"]&.[]("name") }
project.current_status&.[]("text")
project.custom_field_settings&.map { |setting| setting["is_important"] }
project.owner&.fetch("gid")

section_data = client.sections.find_by_id("4").to_h
section_data["project"]&.fetch("gid")
section_data["projects"]&.map { |compact_project| compact_project["name"] }

client.portfolios.find_by_id("5").to_h["members"]&.map { |member| member["gid"] }
client.tags.find_by_id("6").to_h["followers"]&.size
client.users.find_by_id("7").to_h["photo"]&.[]("image_128x128")
client.users.find_by_id("7").photo&.[]("image_60x60")
client.workspaces.find_by_id("1").to_h["email_domains"]&.first
client.webhooks.get_all(workspace: workspace_gid).first&.to_h&.[]("filters")&.first&.[]("action")
client.attachments.find_by_id("8").to_h["size"]&.+(1)
client.custom_fields.find_by_id("9").to_h["enum_options"]&.map { |option| option["name"] }
client.custom_fields.find_by_id("9").enum_options&.map { |option| option["color"] }
client.stories.find_by_id("10").to_h["new_dates"]&.[]("due_on")
client.stories.find_by_id("10").likes&.map { |like| like["gid"] }
client.user_task_lists.find_by_id("11").to_h["owner"]&.fetch("gid")
