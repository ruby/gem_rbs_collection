require "redis"

redis = Redis.new(url: "redis://localhost:6379/15", protocol: 2, reconnect_attempts: [0.1, 0.5])
options = { host: "localhost", port: 6379 }
redis = Redis.new(options)

# @type var ok: String
ok = redis.set("key", "value")
# @type var added: bool
added = redis.set("key", "value", nx: true)
# @type var old: String?
old = redis.set("key", "value", get: true)
# @type var value: String?
value = redis.get("key")
# @type var count: Integer
count = redis.incr("counter")
count = redis.del("key", ["counter"])
# @type var exists: bool
exists = redis.exists?("key")
# @type var values: Array[String?]
values = redis.mget("a", "b")
# @type var mapped: Hash[String, String?]
mapped = redis.mapped_mget("a", "b")
# @type var symbol_mapped: Hash[Symbol, String?]
symbol_mapped = redis.mapped_mget(:a, :b)
# @type var float: Float
float = redis.incrbyfloat("float", 1.5)

# @type var cursor_and_keys: [String, Array[String]]
cursor_and_keys = redis.scan(0, match: "k*", count: 10)
# @type var key_enum: Enumerator[String, nil]
key_enum = redis.scan_each(match: "k*")
redis.scan_each { |key| key.upcase }

# @type var hash: Hash[String, String?]
hash = redis.hgetall("hash")
# @type var pairs: [String, Array[[String, String]]]
pairs = redis.hscan("hash", 0)
# @type var field_values: [String?, String?]
field_values = redis.hmget("hash", "a", "b")

# @type var popped: String?
popped = redis.lpop("list")
# @type var popped_many: Array[String]?
popped_many = redis.lpop("list", 2)
# @type var blocking: [String, String]?
blocking = redis.blpop("list", timeout: 0.1)

# @type var members: Array[String]
members = redis.smembers("set")
# @type var flags: Array[bool]
flags = redis.smismember("set", "a", "b")

# @type var zadded: bool
zadded = redis.zadd("zset", 1, "a")
# @type var zcount: Integer
zcount = redis.zadd("zset", [[1, "a"], [2.5, "b"]])
# @type var score: Float?
score = redis.zscore("zset", "a")
# @type var ranked: Array[String]
ranked = redis.zrange("zset", 0, -1)
# @type var scored: Array[[String, Float]]
scored = redis.zrange("zset", 0, -1, with_scores: true)
# @type var max: [String, Float]?
max = redis.zpopmax("zset")

# @type var entry_id: String
entry_id = redis.xadd("stream", { "field" => "value" })
# @type var entries: Array[[String, Hash[String, String]]]
entries = redis.xrange("stream")
# @type var streams: Hash[String, Array[[String, Hash[String, String]]]]
streams = redis.xread("stream", "0")

# @type var info: Hash[String, String]
info = redis.info
# @type var now: [Integer, Integer]
now = redis.time
# @type var connection: { host: String?, port: Integer?, db: Integer, id: String, location: String }
connection = redis.connection

# @type var replies: Array[untyped]
replies = redis.pipelined do |pipeline|
  # @type var future: Redis::Future[String?]
  future = pipeline.get("key")
  # @type var incr_future: Redis::Future[Integer]
  incr_future = pipeline.incr("counter")
end

# @type var transaction: Array[untyped]?
transaction = redis.multi do |multi|
  multi.set("key", "value")
end

# @type var watched: Integer
watched = redis.watch("key") { |client| client.dbsize }

redis.subscribe_with_timeout(0.1, "channel") do |on|
  on.message { |channel, message| channel + message }
end

distributed = Redis::Distributed.new(["redis://localhost:6379/15"])
# @type var node: Redis?
node = distributed.node_for("key")
# @type var pings: Array[String]
pings = distributed.ping
value = distributed.get("key")
value = distributed["key"]

begin
  redis.get("key")
rescue Redis::CannotConnectError, Redis::CommandError => e
  e.message
end
