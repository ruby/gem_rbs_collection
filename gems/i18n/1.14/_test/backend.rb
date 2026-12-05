require "i18n"
require "i18n/backend/fallbacks"
require "i18n/backend/cache"

# Simple backend
simple = I18n::Backend::Simple.new
simple.store_translations(:en, { greeting: "Hello %{name}" })
simple.store_translations("ja", { greeting: "こんにちは" }, skip_symbolize_keys: false)

# @type var locales: Array[Symbol]
locales = simple.available_locales
# @type var exists: bool
exists = simple.exists?(:en, :greeting)
# @type var translations: Hash[Symbol, untyped]
translations = simple.translations
# @type var loaded: Array[untyped]
loaded = simple.load_translations
loaded = simple.load_translations { |_filename, _data| nil }
simple.translate(:en, :greeting, name: "Alice")
simple.localize(:en, Time.now, "%Y-%m-%d")
simple.localize(:en, Time.now, :short)

# Chain::Implementation and Simple::Implementation include Base
# @type var base: I18n::Backend::Base
base = simple

lazy = I18n::Backend::LazyLoadable.new(lazy_load: false)
# LazyLoadable is a subclass of Simple
# @type var lazy_as_simple: I18n::Backend::Simple
lazy_as_simple = lazy
locales = lazy.available_locales

chain = I18n::Backend::Chain.new(simple, lazy)
base = chain
# @type var backends: Array[untyped]
backends = chain.backends
exists = chain.exists?(:en, :greeting)
locales = chain.available_locales

# Fallbacks
# @type var fallback_locales: Array[Symbol]
fallback_locales = I18n.fallbacks[:ja]
fallback_locales = I18n.fallbacks["ja"]
I18n.fallbacks = [:en, :ja]
I18n.fallbacks = I18n::Locale::Fallbacks.new(ja: :en)
I18n.fallbacks = { ja: [:ja, :en] }
I18n.fallbacks = nil

# Cache
# @type var caching: bool
caching = I18n.perform_caching?

# Transliterator
transliterator = I18n::Backend::Transliterator.get({ "ü" => "ue" })
case transliterator
when I18n::Backend::Transliterator::HashTransliterator
  # @type var transliterated: String
  transliterated = transliterator.transliterate("über")
end
