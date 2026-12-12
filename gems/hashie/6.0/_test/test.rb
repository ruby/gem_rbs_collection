require "hashie"

# @type var version: String
version = Hashie::VERSION
# @type var logger: Logger
logger = Hashie.logger

h = Hashie::Hash[name: "Ada"]
# @type var plain: Hash[untyped, untyped]
plain = h.to_hash(stringify_keys: true)
# @type var str_keys: Hash[untyped, untyped]
str_keys = h.stringify_keys
# @type var mash_from_hash: Hashie::Mash
mash_from_hash = h.to_mash

mash = Hashie::Mash.new({ a: { b: 1 } })
# @type var merged: Hashie::Mash
merged = mash.deep_merge({ a: { c: 2 } })
merged.deep_update({ d: 3 })
# @type var rev: Hashie::Mash
rev = mash.reverse_merge({ a: { b: 0 }, e: 5 })
# @type var shallow: Hashie::Mash
shallow = mash.shallow_merge({ f: 6 })
# @type var mod: Module
mod = mash.to_module(:settings)
mash.with_accessors!
_ = mash.extractable_options?

class PersonDash < Hashie::Dash
  property :name, required: true
  property :age, default: 0
end

# @type var is_prop: bool
is_prop = PersonDash.property?(:name)
# @type var is_req: bool
is_req = PersonDash.required?(:name)
person = PersonDash.new(name: "Ada")
person.update_attributes!(age: 36)
# @type var transformed: Hash[untyped, untyped]
transformed = person.deep_transform_keys(&:to_s)

class UserTrash < Hashie::Trash
  property :first_name, from: :firstName
end
user = UserTrash.new(firstName: "Ada")

clash = Hashie::Clash.new(limit: 10)
_ = clash._parent
_ = clash._end!

arr = Hashie::Array[Hashie::Array["first", "second"]]
_ = arr.dig("0", "1")

class SearchHash < Hashie::Hash
  include Hashie::Extensions::DeepFind
  include Hashie::Extensions::DeepGrep
  include Hashie::Extensions::DeepMerge
  include Hashie::Extensions::DeepFetch
  include Hashie::Extensions::DeepLocate
  include Hashie::Extensions::SymbolizeKeys
end

sh = SearchHash[a: { b: 1, c: 2 }]
_ = sh.deep_find(:b)
# @type var found_all: Array[untyped]
found_all = sh.deep_find_all(:b)
_ = sh.deep_grep(/b/)
_ = sh.deep_fetch(:a, :b)
# @type var locator: ^(Object, untyped, untyped) -> bool
locator = ->(k, _v, _o) { k == :b }
# @type var located: Array[untyped]
located = sh.deep_locate(locator)
_ = sh.deep_merge(a: { d: 3 })
_ = sh.symbolize_keys
