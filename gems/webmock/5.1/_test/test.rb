require "uri"
require "webmock"
require "webmock/rspec/matchers"

WebMock::VERSION + WebMock.version

WebMock.enable!
WebMock.enable! except: 'hello'
WebMock.enable! except: ['hello', 'world']

WebMock.disable!
WebMock.disable! except: 'hello'
WebMock.disable! except: ['hello', 'world']

WebMock.disable_net_connect!(allow_localhost: true, allow: [:selenium, "example.com", /example\.org/, ->(uri) { uri.host == "example.net" }])
WebMock.disable_net_connect!(allow: :selenium)
WebMock.disable_net_connect!(net_http_connect_on_start: true)
WebMock.disallow_net_connect!({ allow: "example.com" })
# @type var allowed: Integer
allowed = WebMock.allow_net_connect!(disallow: ["billing.example.com"]) { 1 }
WebMock.allow_net_connect!(disallow: :selenium)
WebMock.enable_net_connect!
# @type var connect_allowed: boolish
connect_allowed = WebMock.net_connect_allowed?("http://localhost/")
# @type var req_for_net_connect: WebMock::RequestSignature
req_for_net_connect = WebMock::RequestSignature.new(:get, "http://localhost/", headers: { "User-Agent" => "selenium/4.55.0 (ruby)" })
# @type var selenium_ua: bool
selenium_ua = req_for_net_connect.selenium_user_agent?
WebMock.net_connect_allowed_for_request?(req_for_net_connect)
WebMock.net_connect_allowed_by_settings?(Addressable::URI.parse("http://localhost/"), req_for_net_connect)
WebMock.net_connect_explicit_allowed?(:selenium, Addressable::URI.parse("http://localhost/"), req_for_net_connect)

WebMock.show_body_diff!
WebMock.hide_body_diff!
# @type var show_body_diff: bool
show_body_diff = WebMock.show_body_diff?
WebMock.show_stubbing_instructions!
WebMock.hide_stubbing_instructions!
# @type var show_stubbing_instructions: bool
show_stubbing_instructions = WebMock.show_stubbing_instructions?

WebMock.after_request(except: [:net_http]) do |request_signature, response|
  # @type var after_uri: Addressable::URI
  after_uri = request_signature.uri
  # @type var after_status: untyped
  after_status = response.status
end
WebMock.globally_stub_request { |request| { body: "global" } if request.uri.host == "example.com" }
WebMock.globally_stub_request(:after_local_stubs) { |_request| nil }

# @type var config: WebMock::Config
config = WebMock::Config.instance
# @type var query_values_notation: Symbol?
query_values_notation = config.query_values_notation
config.allow = [:selenium, "example.com", /example\.org/]
config.disallow = ["billing.example.com"]

class RackApp
  def self.call(env)
    [200, { "Content-Type" => "text/plain" }, ["rack"]]
  end
end

class WebMockAPITest
  include WebMock::API

  def test_stub_request
    stub = stub_request(:get, "https://example.com/")
      .with(query: { "a" => "1" }, headers: { "Accept" => "application/json" })
      .to_return(status: 200, body: "ok", headers: { "Content-Type" => "text/plain" })
      .then
      .to_return({ status: 500 }, { status: 404 })
      .times(2)
      .then
      .to_raise(StandardError)
      .then
      .to_timeout
    stub.to_return { |request| { body: request.uri.to_s } }
    stub.to_return(body_chunks: ["hel", "lo"])
    # @type var stub_via_then: WebMock::RequestStub
    stub_via_then = stub.then { |s| s.with(query: { "page" => "1" }) }
    # @type var then_result: String
    then_result = stub.then { |s| s.to_s }
    stub.and_return_json(body: { "ok" => true })
    stub.request_pattern.with { |request| request.method == :get }

    stub_http_request(:post, %r{example\.com}).with(body: "x") { |request| "x" == request.body }
    stub_request(:any, Addressable::Template.new("https://example.com/{id}")).and_raise("boom")

    assert_requested(:get, "https://example.com/", times: 1)
    assert_requested(:get, "https://example.com/") { |request| request.headers.nil? }
    assert_requested(stub, at_least_times: 1)
    assert_not_requested(:delete, "https://example.com/")
    refute_requested(stub)
    a_request(:get, "https://example.com/").with(query: { "a" => "1" })

    remove_request_stub(stub)
    reset_executed_requests!
  end

  def test_typed_values
    # @type var stub: WebMock::RequestStub
    stub = stub_request("GET", URI("https://example.com/"))
    stub.to_return(lambda { |request| { body: request.uri.to_s } }, "HTTP/1.1 200 OK\r\n\r\nraw")
    stub.to_rack(RackApp)

    # @type var response: WebMock::Response
    response = stub.response
    # @type var chunks: Array[String]?
    chunks = response.body_chunks
    # @type var chunks_ok: bool
    chunks_ok = response.body_chunks_permitted?(:get)
    # @type var exception: Exception?
    exception = response.exception
    # @type var should_timeout: bool
    should_timeout = response.should_timeout

    # @type var pattern: WebMock::RequestPattern
    pattern = a_request(:get, ->(uri) { uri.path == "/" })
    # @type var signature: WebMock::RequestSignature
    signature = WebMock::RequestSignature.new(:get, "https://example.com/", headers: { "Accept" => "a" })
    # @type var copied_sig: WebMock::RequestSignature
    copied_sig = signature.with_body_values { |v| v }
    # @type var upload_sig: WebMock::RequestSignature
    upload_sig = signature.with_upload_body("raw")
    # @type var multipart_ct: String?
    multipart_ct = signature.multipart_form_content_type
    # @type var headers: Hash[String, String | Array[String]]?
    headers = signature.headers
    # @type var content_type: String?
    content_type = signature.content_type
    # @type var matched: boolish
    matched = pattern.matches?(signature)
    # @type var registered: WebMock::RequestStub?
    registered = WebMock.registered_request?(signature)

    # @type var requests: Array[WebMock::RequestSignature]
    requests = executed_requests
    hash_including(:a, b: "1")
    hash_excluding("c")
  end
end

class WebMockMatchersTest
  include WebMock::API
  include WebMock::Matchers

  def test_matchers
    # @type var matcher: WebMock::RequestPatternMatcher
    matcher = have_been_made.once.with(body: "x")
    # @type var made: bool
    made = matcher.matches?(a_request(:get, "https://example.com/"))
    # @type var message: String
    message = matcher.failure_message
    # @type var requested: WebMock::WebMockMatcher
    requested = have_requested(:get, "https://example.com/").twice
    have_not_requested(:get, "https://example.com/")
    have_not_been_made
  end
end

WebMock.stub_request(:get, "https://example.com/").to_return(body: "ok")
WebMock.reset!
WebMock.reset_callbacks

# @type var json_stub: WebMock::RequestStub
json_stub = WebMock.stub_request(:post, "https://example.com/json").to_return_json([{ body: { "a" => 1 } }], { status: 201 })
# @type var request_registry: WebMock::RequestRegistry
request_registry = WebMock::RequestRegistry.instance
# @type var times_executed: Integer
times_executed = request_registry.times_executed(json_stub)
times_executed = request_registry.times_executed(WebMock.a_request(:post, "https://example.com/json"))
# @type var counter: WebMock::Util::HashCounter[WebMock::RequestSignature]
counter = request_registry.requested_signatures
# @type var counts: Hash[WebMock::RequestSignature, Integer]
counts = counter.hash
counts = counter.snapshot
# @type var selected: Hash[WebMock::RequestSignature, Integer]?
selected = counter.select { |request_signature, count| count > 1 && request_signature.method == :post }
# @type var count: Integer
count = counter.get(WebMock::RequestSignature.new(:get, "https://example.com/"))
counter.each { |request_signature, times| request_signature.uri.to_s * times }

class UriString
  def to_str
    "https://example.com/to_str"
  end
end

# @type var to_str_stub: WebMock::RequestStub
to_str_stub = WebMock.stub_request(:get, UriString.new)
