require "i18n"
require "i18n/gettext/helpers"

# Configuration
I18n.available_locales = [:en, "ja"]
I18n.available_locales = :en
I18n.available_locales = Set[:en, :ja]
I18n.available_locales = %i[en ja de]
I18n.locale = "en"
I18n.default_locale = :en
I18n.default_separator = nil
I18n.enforce_available_locales = true

# @type var locale: Symbol
locale = I18n.locale
# @type var available: Array[Symbol]
available = I18n.available_locales
# @type var separator: String
separator = I18n.default_separator
# @type var enforce: bool
enforce = I18n.enforce_available_locales
# @type var config: I18n::Config
config = I18n.config
# @type var locale_set: Set[Symbol | String]
locale_set = config.available_locales_set
# @type var patterns: Array[Regexp]
patterns = config.interpolation_patterns
# @type var reset_locale: Symbol?
reset_locale = config.locale = nil

# Translation lookups return whatever the translation data holds
I18n.t(:test, locale: :ja, name: "Alice")
I18n.t(nil, default: "Hi %{name}", name: "David")
I18n.t(default: "Fuh")
I18n.t(1)
I18n.translate!(:test)
# @type var bulk: Array[untyped]
bulk = I18n.t([:foo, :bar], scope: :baz)
# A key typed as a scalar or an Array of keys
# @type var key_or_keys: Symbol | Array[Symbol]
key_or_keys = [:foo, :bar]
I18n.t(key_or_keys)
I18n.t!(key_or_keys)
bulk = I18n.t!(%w[foo bar])
# @type var keys: Array[String]
keys = I18n.interpolation_keys("test", locale: :en)
# @type var exists: bool
exists = I18n.exists?(:test, :en)
exists = I18n.exists?("test", locale: "ja")
# @type var ascii: String
ascii = I18n.transliterate("Jürgen", locale: :de, replacement: "?")
I18n.l(Time.now, format: :short)
I18n.localize(Time.now, locale: :en, format: "%Y")
# @type var in_locale: Integer
in_locale = I18n.with_locale(:ja) { 1 }
# @type var normalized: Array[Symbol | Integer | bool]
normalized = I18n.normalize_keys(:en, "a.1.true", nil)
# @type var available_p: bool
available_p = I18n.locale_available?("en")

# Interpolation
# @type var interpolated: String
interpolated = I18n.interpolate("Hello %{name}", { name: "Alice" })
interpolated = I18n.interpolate_hash("%{count} items", { count: 2 })
I18n.reserve_key(:my_option)

# Utils
# @type var excepted: Hash[Symbol, Integer]
excepted = I18n::Utils.except({ a: 1, b: 2 }, :a)
I18n::Utils.deep_merge({ a: { b: 1 } }, { a: { c: 2 } }) { |_key, _this, other| other }
I18n::Utils.deep_symbolize_keys({ "a" => { "b" => 1 } })

# Exceptions
missing = I18n::MissingTranslation.new(:en, :foo, { scope: :bar })
# @type var message: String
message = missing.message
# @type var missing_data: I18n::MissingTranslationData
missing_data = missing.to_exception
# @type var missing_keys: Array[Symbol | Integer | bool | String]
missing_keys = missing_data.keys
# @type var handled: String
handled = I18n::ExceptionHandler.new.call(missing, :en, :foo, {})

begin
  I18n.t(:missing, raise: true)
rescue I18n::MissingInterpolationArgument => e
  # @type var interpolation_key: Symbol
  interpolation_key = e.key
  # @type var interpolation_string: String
  interpolation_string = e.string
rescue I18n::ReservedInterpolationKey => e
  # @type var reserved_key: Symbol
  reserved_key = e.key
rescue I18n::InvalidPluralizationData => e
  # @type var plural_key: Symbol
  plural_key = e.key
rescue I18n::MissingTranslationData => e
  # @type var missing_locale: Symbol | String
  missing_locale = e.locale
rescue I18n::ArgumentError => e
  # @type var error_message: String
  error_message = e.message
end

# Locale fallbacks and tags
fallbacks = I18n::Locale::Fallbacks.new(:"en-GB", :"de-AT" => :de)
fallbacks.map(ca: :"es-ES")
# @type var chain: Array[Symbol]
chain = fallbacks[:"de-AT"]
chain = fallbacks.defaults
# @type var tag: I18n::Locale::Tag::Simple
tag = I18n::Locale::Tag::Simple.tag("de-AT")
# @type var subtags: Array[String]
subtags = tag.subtags
# @type var parents: Array[I18n::Locale::Tag::Simple]
parents = tag.self_and_parents
rfc = I18n::Locale::Tag::Rfc4646.tag("de-Latn-AT")
# @type var region: String?
region = rfc&.region

# Gettext
class GettextUser
  include I18n::Gettext::Helpers

  def run
    _("apple")
    ngettext("An apple", "%{count} apples", 2)
    nsgettext(["Fruits|apple", "apples"], 2)
    npgettext("Fruits", "apple", "apples", 2)
  end
end
# @type var plural_keys: Array[Symbol]
plural_keys = I18n::Gettext.plural_keys(:en)
