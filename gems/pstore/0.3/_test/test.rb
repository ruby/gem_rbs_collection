require "pstore"

PStore.new("test.pstore", true)
PStore.new("test.pstore", thread_safe: true)
PStore.new("test.pstore", ultra_safe: true)
PStore.new("test.pstore", follow_symlink: false)
PStore.new("test.pstore", true, ultra_safe: true)
PStore.new("test.pstore", false, thread_safe: true, ultra_safe: true, follow_symlink: false)

# @type var store: PStore[Symbol, Integer]
store = PStore.new("test.pstore")
store.ultra_safe = true
store.ultra_safe
store.path.upcase

store.transaction do
  store[:foo] = 1
  store[:foo]&.succ
  store.fetch(:foo, 0).succ
  store.key?(:foo)
  store.root?(:foo)
  store.keys.map(&:to_proc)
  store.roots.size
  store.delete(:foo)&.succ
  store.commit
end

store.transaction(true) do
  store.abort
end
