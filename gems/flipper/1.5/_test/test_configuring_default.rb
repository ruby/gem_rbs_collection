require 'bundler/setup'
require 'flipper'

Flipper.configure do |config|
  config.adapter { Flipper::Adapters::Memory.new(nil, threadsafe: true) }
  config.named(:billing) do |billing|
    billing.adapter { Flipper::Adapters::Memory.new }
    billing.memoize = true
    billing.preload = false
  end
end

# @type var names: Array[Symbol]
names = Flipper.configuration.named_instance_names
# @type var billing_cfg: Flipper::NamedConfiguration?
billing_cfg = Flipper.configuration.named_configuration(:billing)
# @type var billing_proxy: Flipper::NamedProxy
billing_proxy = Flipper.named(:billing)
billing_proxy.enable(:invoicing)
# @type var invoicing_enabled: bool
invoicing_enabled = billing_proxy.enabled?(:invoicing)

# @type var reserved: bool
reserved = Flipper.reserved_key?(:__flipper_sync_version)
# @type var stack: String
stack = Flipper.adapter_stack
# @type var ro: bool
ro = Flipper.read_only?

Flipper.enable(:search)
Flipper.disable(:search)

enabled_actor = Flipper::Actor.new("1", { plan: "pro" })
disabled_actor = Flipper::Actor.new("2")
Flipper.enable_actor(:search, enabled_actor)
Flipper.enabled?(:search, enabled_actor)
Flipper.enabled?(:search, disabled_actor)

expr = Flipper.property(:plan)
Flipper.enable_expression(:beta, Flipper.all(expr, Flipper.boolean(true)))
Flipper.add_expression(:beta, Flipper.feature_enabled(:search))
Flipper.remove_expression(:beta, expr)
Flipper.expression(:beta)
Flipper.disable_expression(:beta)

mem = Flipper::Adapters::Memory.new
# @type var snap: Flipper::Adapters::Memory
snap = mem.snapshot
mem.import(snap, keep_newer: true)
