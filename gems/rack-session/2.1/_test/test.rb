require "rack"
require "rack/session"

secret = "x" * 64

app = Rack::Builder.new do
  use Rack::Session::Cookie, secrets: [secret], key: "_app_session", same_site: :lax, expire_after: 3600
  run do |env|
    session = env[Rack::RACK_SESSION] #: Rack::Session::Abstract::SessionHash
    session["count"] = 1
    session[:user_id] = 1
    session.fetch("user_id", nil)
    session.key?(:user_id)
    session.delete("count")
    session.to_hash.keys.first&.length
    session.options[:skip] = true
    # @type var stored: Integer
    stored = session.store("count", 2)
    # @type var exists: bool?
    exists = session.exists?
    # @type var pairs: Enumerator[[String, untyped], Hash[String, untyped]]
    pairs = session.each
    pairs.to_a
    [200, { "content-type" => "text/plain" }, ["ok"]]
  end
end

Rack::Session::Pool.new(app.to_app, expire_after: 3600).pool.size
Rack::Session::Cookie.new(app.to_app, coder: Rack::Session::Cookie::Base64::JSON.new, let_coder_handle_secure_encoding: true).coder

encryptor = Rack::Session::Encryptor.new(secret)
data = encryptor.encrypt({ "user_id" => 1 })
data.length
encryptor.decrypt(data)

begin
  encryptor.decrypt("invalid")
rescue Rack::Session::Encryptor::Error => e
  e.message
end

Rack::Session::SessionId.new("abc").private_id.length

class MyStore < Rack::Session::Abstract::PersistedSecure
  private

  def find_session(req, sid)
    [sid || generate_sid, {}]
  end

  def write_session(req, sid, session, options)
    sid
  end

  def delete_session(req, sid, options)
    generate_sid
  end
end

store = MyStore.new(app.to_app)
store.commit_session(Rack::Request.new({}), Rack::Response.new)
store.commit_session(Rack::Request.new({}), Rack::Response::Raw.new(200, {}))

class MyPlainStore < Rack::Session::Abstract::Persisted
  private

  def find_session(req, sid)
    # @type var new_sid: String
    new_sid = generate_sid
    [sid || new_sid, {}]
  end
end

# @type var cookie_sid: Rack::Session::Cookie::SessionId
cookie_sid = Rack::Session::Cookie::SessionId.new(Rack::Session::SessionId.new("abc"), "data")
cookie_sid.cookie_value
cookie_sid.public_id.length
cookie_sid.__getobj__
