require "drb/drb"
require "drb/acl"
require "drb/timeridconv"
require "drb/extserv"
require "drb/extservm"

class Front
  include DRbUndumped

  def greet(name)
    "hello #{name}"
  end
end

class NullProtocol
  def self.open(uri, _config)
    raise DRb::DRbBadScheme, uri
  end

  def self.open_server(uri, _config)
    raise DRb::DRbBadScheme, uri.to_s
  end

  def self.uri_option(uri, _config)
    raise DRb::DRbBadScheme, uri
  end
end

# @type var server: DRb::DRbServer
server = DRb.start_service("druby://localhost:0", Front.new)
DRb.start_service
DRb.start_service(nil, nil, { verbose: false })
DRb.start_service(nil, nil, ACL.new(%w[deny all allow 127.0.0.1]))

# @type var uri: String
uri = DRb.uri
uri = server.uri

# @type var current: DRb::DRbServer
current = DRb.current_server
# @type var primary: DRb::DRbServer?
primary = DRb.primary_server
DRb.primary_server = current
# @type var fetched: DRb::DRbServer?
fetched = DRb.fetch_server(uri)
DRb.regist_server(server)
DRb.remove_server(server)

# @type var here: bool
here = DRb.here?(uri)
here = server.here?(uri)

# @type var config: Hash[Symbol, untyped]
config = DRb.config
config = server.config
DRb.front
server.front

# @type var thread: Thread?
thread = DRb.thread
# @type var server_thread: Thread
server_thread = server.thread

# @type var id_conv: DRb::DRbIdConv
id_conv = DRb.install_id_conv(DRb::DRbIdConv.new)
id_conv = DRb::DRbServer.default_id_conv(DRb::TimerIdConv.new(60))
# @type var acl: ACL?
acl = DRb.install_acl(ACL.new)
acl = DRb::DRbServer.default_acl(nil)

DRb::DRbServer.default_argc_limit(256)
DRb::DRbServer.default_load_limit(0xffffffff)
DRb::DRbServer.verbose = true
DRb::DRbServer.verbose
server.verbose = false
server.verbose

# @type var alive: bool
alive = server.alive?
server.check_insecure_method(Front.new, :greet)

# @type var id: Integer?
id = DRb::DRbIdConv.new.to_id(Front.new)
DRb::DRbIdConv.new.to_obj(0)
DRb.to_obj(DRb.to_id(Front.new))
server.to_obj(server.to_id(Front.new))

# @type var remote: DRb::DRbObject
remote = DRbObject.new_with_uri(uri)
remote = DRb::DRbObject.new(nil, uri)
remote = DRb::DRbObject.new(Front.new)
remote = DRb::DRbObject.new_with(uri, nil)
# @type var remote_uri: String?
remote_uri = remote.__drburi
remote.__drbref
remote.respond_to?(:greet)

DRb::DRbProtocol.add_protocol(NullProtocol)

begin
  DRb.current_server
rescue DRb::DRbServerNotFound, DRb::DRbConnError, DRb::DRbBadURI, DRb::DRbBadScheme => e
  e.message
rescue DRb::DRbRemoteError => e
  # @type var reason: String
  reason = e.reason
rescue DRb::DRbUnknownError => e
  # @type var unknown: DRb::DRbUnknown
  unknown = e.unknown
  # @type var name: String?
  name = unknown.name
  # @type var buf: String
  buf = unknown.buf
  unknown.reload
  # @type var error: DRb::DRbUnknownError
  error = unknown.exception
end

manager = DRb::ExtServManager.new
DRb::ExtServManager.command["service"] = %w[ruby service.rb]
manager.uri = uri
manager.register("service", DRbObject.new(nil, uri)).unregister("service")
manager.regist("service", nil).unregist("service")
manager.service("service")

ext = DRb::ExtServ.new(uri, "service")
# @type var ext_server: DRb::DRbServer?
ext_server = ext.server
# @type var ext_front: DRb::DRbObject
ext_front = ext.front
ext.alive?
ext.stop_service

list = ACL.new(%w[deny all allow 192.168.1.1], ACL::ALLOW_DENY)
list.install_list(%w[allow localhost])
# @type var allowed: bool
allowed = list.allow_addr?(["AF_INET", 10, "localhost", "127.0.0.1"])
allowed = ACL::ACLEntry.new("*").match(["AF_INET", 10, "localhost", "127.0.0.1"])
entries = ACL::ACLList.new
entries.add("192.168.0.0/24")
allowed = entries.match(["AF_INET", 10, "localhost", "127.0.0.1"])

server.stop_service
DRb.stop_service
