# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "logger"
require "pathname"
require "propshaft"

Propshaft::VERSION.upcase
Propshaft.logger = Logger.new($stdout)
Propshaft.logger.info("hello")

# Errors
begin
  raise Propshaft::MissingAssetError, "application.css"
rescue Propshaft::Error => e
  e.message.upcase
end

# Assembly, LoadPath, Asset, Compilers
config = ActiveSupport::OrderedOptions.new
assembly = Propshaft::Assembly.new(config)
assembly.prefix.upcase
assembly.reveal.first&.to_s
assembly.reveal(:path).first&.to_s

compilers = assembly.compilers
compilers.register("text/css", Propshaft::Compiler::CssAssetUrls)
compilers.register("text/javascript", Propshaft::Compiler::JsAssetUrls)
compilers.register("text/javascript", Propshaft::Compiler::SourceMappingUrls)
compilers.any?

load_path = Propshaft::LoadPath.new([Pathname.new("app/assets")], compilers: compilers, version: "1", integrity_hash_algorithm: "sha256")
load_path.paths.first&.to_s
load_path.version&.upcase
load_path.integrity_hash_algorithm&.upcase
load_path.asset_paths_by_type("css").first&.upcase
load_path.asset_paths_by_glob("app/assets/**/*.css").first&.upcase

asset = load_path.find("application.css")
if asset
  asset.path.to_s
  asset.logical_path.to_s
  asset.content(encoding: "UTF-8").upcase
  asset.compiled_content.upcase
  asset.content_type&.to_s
  asset.content_type_with_charset.to_s
  asset.length + 1
  asset.digest.upcase
  asset.integrity(hash_algorithm: "sha256").upcase
  asset.digested_path.to_s
  asset.fresh?("abc12345")
  compilers.compilable?(asset)
  compilers.compile(asset).upcase
  compilers.referenced_by(asset).size
  load_path.find_referenced_by(asset).size

  css_compiler = Propshaft::Compiler::CssAssetUrls.new(assembly)
  css_compiler.compile(asset, "body {}").upcase
  css_compiler.referenced_by(asset).size
  js_compiler = Propshaft::Compiler::JsAssetUrls.new(assembly)
  js_compiler.compile(asset, "").upcase
  map_compiler = Propshaft::Compiler::SourceMappingUrls.new(assembly)
  map_compiler.compile(asset, "").upcase
end

path_and_digest = Propshaft::Asset.extract_path_and_digest("application-abc12345.css")
path_and_digest[0].upcase
path_and_digest[1]&.upcase

# Manifest & ManifestEntry
manifest = load_path.manifest
entry = Propshaft::Manifest::ManifestEntry.new(logical_path: "app.css", digested_path: "app-12345678.css", integrity: "sha256-xyz")
manifest << entry
manifest.push(entry)
manifest["app.css"]&.digested_path&.upcase
manifest["app.css"]&.to_h
manifest.to_json.upcase
manifest.transform_values { |e| e.digested_path }
manifest.delete("app.css")

loaded_manifest = Propshaft::Manifest.from_path(Pathname.new(".manifest.json"))
loaded_manifest["app.css"]&.integrity&.upcase

# OutputPath & Processor
output_path = Propshaft::OutputPath.new(Pathname.new("public/assets"), manifest)
output_path.files.each_value { |info| info[:logical_path].upcase }
output_path.clean(2, 3600)

processor = assembly.processor
processor.process
processor.clean(2)
processor.clobber

# Resolvers
dynamic_resolver = Propshaft::Resolver::Dynamic.new(load_path: load_path, prefix: "/assets")
dynamic_resolver.resolve("application.css")&.upcase
dynamic_resolver.integrity("application.css")&.upcase
dynamic_resolver.read("application.css")&.upcase

static_resolver = Propshaft::Resolver::Static.new(manifest_path: Pathname.new(".manifest.json"), prefix: "/assets")
static_resolver.resolve("application.css")&.upcase
static_resolver.integrity("application.css")&.upcase
static_resolver.read("application.css", encoding: "UTF-8")&.upcase

# Rack middleware & Helper
rack_app = ->(_env) { [200, { "content-type" => "text/plain" }, ["ok"]] }
server = Propshaft::Server.new(rack_app, assembly)
server.call({ "PATH_INFO" => "/assets/app.css", "REQUEST_METHOD" => "GET" })
server.inspect.upcase

quiet = Propshaft::QuietAssets.new(rack_app)
quiet.call({ "PATH_INFO" => "/assets/app.css" })

class ViewContext
  include Propshaft::Helper
end

ctx = ViewContext.new
ctx.asset_integrity("application.css")&.upcase
ctx.compute_asset_path("application.css").upcase
ctx.stylesheet_link_tag(:all).upcase
ctx.javascript_include_tag("application").upcase
ctx.all_stylesheets_paths.first&.upcase
ctx.app_stylesheets_paths.first&.upcase
