# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "solid_cache"
require "active_support/cache/solid_cache_store"

SolidCache::VERSION.upcase

config = SolidCache::Configuration.new(
  store_options: { max_age: 3600 },
  databases: [:cache_shard1, :cache_shard2],
  encrypt: false,
  size_estimate_samples: 5000
)
config.store_options.keys
config.connects_to&.keys
config.size_estimate_samples + 1
config.sharded?
config.shard_keys.first&.to_sym
config.encrypt?

SolidCache.configuration = config
SolidCache.configuration.shard_keys

# MaglevHash
maglev = SolidCache::MaglevHash.new([:shard1, :shard2])
maglev.nodes.first&.to_sym
maglev.node("my_key").to_sym

# Connections
sharded = SolidCache::Connections::Sharded.new([:shard1, :shard2])
sharded.names.first&.to_sym
sharded.count + 1
sharded.assign(["a", "b"]).keys
sharded.with(:shard1) { 42 } + 1
sharded.with_connection_for("a") { "ok" }.upcase

single = SolidCache::Connections::Single.new(:cache)
single.name.to_sym
single.names.first&.to_sym
single.count + 1
single.assign(["a"]).keys

unmanaged = SolidCache::Connections::Unmanaged.new
unmanaged.names.first&.to_sym
unmanaged.count + 1
unmanaged.assign(["a"]).keys

conns = SolidCache::Connections.from_config([:cache_shard1])
conns.count + 1

# Store & ActiveSupport::Cache::SolidCacheStore
SolidCache::Store.supports_cache_versioning?
store = ActiveSupport::Cache::SolidCacheStore.new(max_age: 3600, expiry_method: :thread)
store.setup!
store.max_key_bytesize + 1
store.clear_with.to_sym
store.expiry_batch_size + 1
store.expiry_method.to_sym
store.expires_per_write.round
store.increment("counter", 1)&.+(1)
store.decrement("counter", 1)&.+(1)
store.clear
store.track_writes(1)
store.connections.count + 1
stats = store.stats
stats[:connections] + 1
stats[:connection_stats].each_value { |s| s[:entries] + 1 }

# Record, Entry, ExpiryJob
SolidCache::Record.disable_instrumentation { "ok" }.upcase
SolidCache::Record.with_shard(:shard1) { 1 } + 1

SolidCache::Entry.write("k", "v")
SolidCache::Entry.write_multi([{ key: "k", value: "v" }])
SolidCache::Entry.read("k")&.upcase
SolidCache::Entry.read_multi(["k"]).keys
SolidCache::Entry.delete_by_key("k") + 1
SolidCache::Entry.clear_truncate
SolidCache::Entry.clear_delete + 1
SolidCache::Entry.lock_and_write("k") { |v| v || "new" }&.upcase
SolidCache::Entry.id_range + 1
SolidCache::Entry.expire(100, max_age: 3600, max_entries: nil, max_size: nil)&.+(1)
SolidCache::Entry.estimated_size + 1
SolidCache::Entry.largest_byte_sizes(10)
SolidCache::Entry.in_key_hash_range(0..100)
SolidCache::Entry.up_to_byte_size(1024)

SolidCache::ExpiryJob.new.perform(100, shard: :shard1, max_age: 3600)&.+(1)
