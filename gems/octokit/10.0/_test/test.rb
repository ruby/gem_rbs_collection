require "octokit"

client = Octokit::Client.new(
  access_token: "personal_access_token",
  manage_ghes_endpoint: "https://ghes.example.com",
  manage_ghes_username: "admin",
  manage_ghes_password: "secret"
)

client.user

repo = Octokit::Repository.new("ruby/gem_rbs_collection")
repo.slug
repo.path
repo.url
Octokit::Repository.from_url("https://github.com/ruby/gem_rbs_collection")
Octokit::Repository.path("ruby/gem_rbs_collection")

Octokit::ManageGHESClient.new(
  manage_ghes_endpoint: "https://ghes.example.com",
  manage_ghes_username: "admin",
  manage_ghes_password: "secret"
)

Octokit.client
Octokit.manage_ghes_client

repo_name = "ruby/gem_rbs_collection"

client.repository(repo_name)
client.branch(repo_name, "main")

client.ref(repo_name, "heads/main")
client.create_ref(repo_name, "heads/pr_source_branch", "1234567")
client.commit(repo_name, "1234567")

file_body_sha = client.create_blob(repo_name, "aaa")

client.create_tree(repo_name,
                   [{ path: "test.txt", mode: "100644", type: "blob", sha: file_body_sha }],
                   base_tree: "1234567",
)

client.create_commit(
  repo_name,
  "commit message",
  "1234567",
  "1234567",
  author: {
    name: "user",
    email: "user@example.com",
  },
)

client.update_ref(repo_name, "heads/pr_source_branch", "1234567", true)

client.create_pull_request(repo_name, "main", "pr_source_branch", "title", "body", draft: true)
client.create_pull_request(repo_name, "main", "pr_source_branch", "title")

client.add_labels_to_an_issue(repo_name, 1, %w(bug))

client.add_assignees(repo_name, 1, %w(user))

client.request_pull_request_review(repo_name, 1, reviewers: %w(user))
