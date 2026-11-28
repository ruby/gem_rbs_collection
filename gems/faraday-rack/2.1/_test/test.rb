require "faraday"
require "faraday/rack"

class MyRackApp
  def call(env)
    [200, { "content-type" => "text/plain" }, ["hello #{env["PATH_INFO"]}"]]
  end
end

# @type var version: String
version = Faraday::Rack::VERSION

# @type var special_headers: Array[String]
special_headers = Faraday::Adapter::Rack::SPECIAL_HEADERS

# @type var adapter: Faraday::Adapter::Rack
adapter = Faraday::Adapter::Rack.new(nil, MyRackApp.new)

env = Faraday::Env.new
env.method = :get
env.url = URI::HTTP.build(host: "example.com", path: "/hello")
env.request = Faraday::RequestOptions.new
env.request_headers = { "Accept" => "text/plain" }

# @type var response: Faraday::Response
response = adapter.call(env)

conn = Faraday.new(url: "http://example.com") do |builder|
  builder.adapter :rack, MyRackApp.new
end
conn.get("/hello")
