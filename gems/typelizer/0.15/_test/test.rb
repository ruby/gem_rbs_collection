require "typelizer"

_version = Typelizer::VERSION #: String
_mapping = Typelizer::TYPE_MAPPING #: Hash[Symbol, Symbol]
_globals = Typelizer::DEFAULT_TYPES_GLOBAL #: Array[String]
_enabled = Typelizer.enabled? #: bool
_logger = Typelizer.logger #: Logger
_bases = Typelizer.base_classes #: Set[String]

Typelizer.configure do |config|
  config.verbatim_module_syntax = true
  config.prefer_double_quotes = true
  config.comments = true
  config.null_strategy = :nullable
  config.types_import_path = "@/types/serializers"
  config.output_dir = Pathname.new("tmp/types/serializers")
  config.routes.enabled = true
  config.routes.output_dir = Pathname.new("tmp/routes")
  config.routes.exclude = [%r{\A/(up|rails)}]
  config.routes.format = :ts
end

cfg = Typelizer.configuration #: Typelizer::Configuration
_ts = cfg.routes.ts? #: bool
_js = cfg.routes.js? #: bool
_ext = cfg.routes.file_ext #: String
_wcfg = cfg.writer_config #: Typelizer::Config
_custom = cfg.writer(:admin) do |w|
  w.output_dir = Pathname.new("tmp/types/admin")
  w.prefer_double_quotes = false
end
_wdir = _custom.output_dir #: Pathname | String
_copied = _custom.with_overrides(comments: false) #: Typelizer::Config
cfg.reset_writers!

class TypelizerTestSerializer
  include Typelizer::DSL

  typelize_from "User"
  typelize name: :string, age: [:number, { nullable: true }]
  typelize_meta total: :number
  typelizer_config do
    self.null_strategy = :nullable_and_optional
  end
end

prop = Typelizer::Property.new(
  name: :status,
  type: :string,
  optional: false,
  nullable: true,
  multi: false,
  column_name: :status,
  column_type: :string,
  enum: %w[active archived],
  enum_type_name: "UserStatus"
)
_rendered = prop.render(sort_order: :alphabetical, prefer_double_quotes: true) #: String
_str = prop.to_s #: String
_fp = prop.fingerprint #: String
_edef = prop.enum_definition #: String?
_ert = prop.enum_runtime_definition #: String?
_p2 = prop.with(optional: true) #: Typelizer::Property

_schema = Typelizer::OpenAPI.property_schema(prop, openapi_version: "3.1") #: Hash[Symbol | String, untyped]
_schemas = Typelizer.openapi_schemas(openapi_version: "3.0") #: Hash[String, Hash[Symbol | String, untyped]]
_ifaces = Typelizer.interfaces #: Array[Typelizer::Interface]
_gen = Typelizer::Generator.new
_gen.call(force: false, skip_check: false)
