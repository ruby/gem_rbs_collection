require "rack"

app = Rack::Builder.new do
  use Rack::ShowExceptions
  use Rack::Lint
  run { |_env| [200, { "content-type" => "text/plain" }, ["Hello"]] }
end.to_app

Rack::Builder.load_file("config.ru")

# Rack::Headers downcases keys
headers = Rack::Headers.new
headers["Content-Type"] = "text/plain"
headers["set-cookie"] = ["a=1", "b=2"]

response = Rack::Response.new(["Hello"], 200)
response.headers["x-frame-options"] = "DENY"
response.no_entity_body?
Rack::Utils.set_cookie_header("session", { value: "abc", path: "/", httponly: true }).length
Rack::Utils.delete_set_cookie_header("session").length
Rack::Utils.default_query_parser.bytesize_limit.zero?
Rack::Utils.multipart_total_part_limit.zero?
Rack::Request.forwarded_priority.first

request = Rack::Request.new(Rack::MockRequest.env_for("/?a=1"))
request.ip&.length
request.form_pairs.size

mock_response = Rack::MockRequest.new(app).get("/")
mock_response.cookie("session")&.value&.first

Rack::QueryParser.make_default(32, bytesize_limit: 1024).parse_nested_query("a=1")

begin
  Rack::Utils.parse_nested_query("a[]=1&a[b]=2")
rescue Rack::BadRequest => e
  e.message
end

Rack::Builder.new do
  use Rack::RewindableInput::Middleware
  run app
end

env = Rack::MockRequest.env_for("/path?a=1", "HTTP_COOKIE" => "a=1")

# @type var head_response: Rack::response
head_response = Rack::Head.new(app).call(env)
status, = head_response
status.to_i

# @type var release: String
release = Rack.release
release.length

# @type var cascade: Rack::Cascade
cascade = Rack::Cascade.new([app], [404, 405])
cascade.add(app).size

# @type var request: Rack::Request
request = Rack::Request.new(env)
# @type var server_port: String?
server_port = request.server_port
server_port&.to_i
# @type var cookies: Hash[String, String?]
cookies = request.cookies
cookies.size
request.delete_param("a")

response = Rack::Response.new("body", 200, { "content-type" => "text/plain" })
# @type var cookie_header: String | Array[String]
cookie_header = response.set_cookie("session", { value: "abc", path: "/" })
cookie_header.size
# @type var header_value: (String | Array[String])?
header_value = response.get_header("content-type")
header_value&.size
# @type var length: Integer?
length = response.length
length&.succ
# @type var finished: Rack::response
finished = response.finish { |r| r.write("streamed") }
finished.size

# @type var escaped: String
escaped = Rack::Utils.escape(:sym)
escaped.length
# @type var nested: Hash[String, untyped]
nested = Rack::Utils.parse_nested_query("a[b]=1")
nested.size
# @type var flat: Hash[String, String | Array[String?] | nil]
flat = Rack::Utils.parse_query("a=1&a=2&b")
flat.size
# @type var query: String
query = Rack::Utils.build_nested_query({ "a" => { "b" => "1" } })
query.length
# @type var best: String?
best = Rack::Utils.best_q_match("text/html;q=0.5, */*", ["text/html", "application/json"])
best&.length
# @type var ranges: Array[Range[Integer]]?
ranges = Rack::Utils.byte_ranges(env, 100, max_ranges: 10)
ranges&.size
# @type var code: Integer
code = Rack::Utils.status_code(:not_found)
code.succ
# @type var parsed_cookies: Hash[String, String?]
parsed_cookies = Rack::Utils.parse_cookies_header("a=1; b")
parsed_cookies.size
# @type var depth_limit: Integer
depth_limit = Rack::Utils.param_depth_limit
depth_limit.succ

# @type var pairs: Array[[String, String?]]
pairs = Rack::QueryParser.make_default(16).parse_query_pairs("a=1&b")
pairs.size

# @type var files_response: [Integer, Hash[String, String], Array[String] | Rack::Files::BaseIterator]
files_response = Rack::Files.new(".").call(env)
files_response[0].succ

# @type var media_type: String?
media_type = Rack::MediaType.type("text/html; charset=utf-8")
media_type&.length

# @type var mime_type: String
mime_type = Rack::Mime.mime_type(".html")
mime_type.length

# @type var method_override: String?
method_override = Rack::MethodOverride.new(app).method_override(env)
method_override&.length

# @type var dumped: String
dumped = Rack::ShowExceptions.new(app).dump_exception(RuntimeError.new("boom"))
dumped.length

# @type var multipart_body: String?
multipart_body = Rack::Multipart.build_multipart({ "a" => "1" })
multipart_body&.length

# @type var mock_get: Rack::MockResponse
mock_get = Rack::MockRequest.new(app).get("/", "HTTP_ACCEPT" => "text/html", lint: true)
# @type var errors: String?
errors = mock_get.errors
errors&.length

# @type var rewindable: String?
rewindable = Rack::RewindableInput.new(StringIO.new("data")).read(2)
rewindable&.length

handler = Class.new { include Rack::Events::Abstract }.new
Rack::Events.new(app, [handler])

Rack::QueryParser::DEFAULT_SEP.source
Rack::QueryParser::COMMON_SEP.fetch(";").source
Rack::Utils::DEFAULT_SEP.source
Rack::Utils::COMMON_SEP.fetch(";").source
