# frozen_string_literal: true

require "trilogy"

Trilogy::VERSION.upcase
Trilogy::SSL_VERIFY_IDENTITY + 1
(Trilogy::QUERY_FLAGS_DEFAULT | Trilogy::QUERY_FLAGS_FLATTEN_ROWS).to_i
Trilogy::SERVER_STATUS_IN_TRANS + 0
Trilogy::SET_SERVER_MULTI_STATEMENTS_ON + 0
Trilogy::CHARSET_UTF8MB4_GENERAL_CI + 0

Trilogy::Encoding.find("utf8mb4").name
Trilogy::Encoding.charset("utf8mb4")&.+(1)
Trilogy::Encoding::RUBY_ENCODINGS["utf8mb4"]&.upcase
Trilogy::Encoding::CHARSETS["utf8mb4"]&.+(1)
Trilogy::Encoding::UNSUPPORTED_ENCODINGS.first&.upcase

result = Trilogy::Result.new(["id", "name"], [[1, "alice"], [2, "bob"]], 0.001, true, 2, 10)
result.fields.first&.upcase
result.rows.length
result.query_time.round(3)
result.affected_rows + 1
result.last_insert_id + 1
result.in_transaction? && true
result.count + 1
result.size + 1
result.each { |row| _ = row }
result.each_hash { |hash| hash["id"] }
result.each_hash.to_a
result.each.to_a

proto_err = Trilogy::ProtocolError.from_code("syntax error", 1064)
proto_err.error_code&.+(1)
proto_err.message.upcase

sys_err = Trilogy::SyscallError.from_errno(Errno::ECONNREFUSED::Errno, "refused")
sys_err.errno
sys_err.error_code

Trilogy::SynchronizationError.new.message.upcase
Trilogy::BaseError.new("msg", 100).error_code&.+(1)
Trilogy::TimeoutError.new("timeout").message.upcase
Trilogy::QueryError.new("bad sql").message.upcase
Trilogy::CastError.new("bad cast").message.upcase
Trilogy::SSLError.new("ssl").message.upcase
Trilogy::ConnectionClosed.new("closed").message.upcase
Trilogy::EOFError.new("eof").message.upcase
Trilogy::AuthPluginError.new("auth").message.upcase

client = Trilogy.new(
  host: "127.0.0.1",
  port: 3306,
  username: "root",
  database: "app",
  encoding: "utf8mb4",
  ssl_mode: Trilogy::SSL_DISABLED
)
client.encoding.name
client.connection_options[:host]
res = client.query("SELECT 1")
res.fields.first&.upcase
res2 = client.query_with_flags("SELECT 1", Trilogy::QUERY_FLAGS_DEFAULT)
res2.count + 1
client.escape("a'b").upcase
client.change_db("app")
client.select_db("app")
client.ping
client.check
client.discard!
client.closed?
client.last_insert_id + 1
client.affected_rows + 1
client.warning_count + 1
client.last_gtid&.upcase
client.query_flags + 0
client.query_flags = Trilogy::QUERY_FLAGS_DEFAULT
client.read_timeout.round(1)
client.read_timeout = 5.0
client.read_timeout = nil
client.write_timeout.round(1)
client.write_timeout = 5.0
client.write_timeout = nil
client.server_status + 0
client.server_version.upcase
client.in_transaction?
info = client.server_info
info[:version].upcase
info[:id]&.+(1)
client.connected_host&.upcase
client.more_results_exist?
client.next_result&.count
client.abandon_results! + 1
client.set_server_option(Trilogy::SET_SERVER_MULTI_STATEMENTS_ON)
client.close
