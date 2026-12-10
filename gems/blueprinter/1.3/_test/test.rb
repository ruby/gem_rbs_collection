require "blueprinter"

Blueprinter::VERSION.upcase
Blueprinter::EMPTY_COLLECTION.upcase
Blueprinter::EMPTY_HASH.upcase
Blueprinter::EMPTY_STRING.upcase

class CustomExtractor < Blueprinter::Extractor
  def extract(field_name, _object, _local_options, _options = {})
    field_name
  end
end

class CustomTransformer < Blueprinter::Transformer
  def transform(hash, _object, _options = {})
    hash[:transformed] = true
    hash
  end
end

class CustomExtension < Blueprinter::Extension
  def pre_render(object, _blueprint, _view, _options)
    object
  end
end

Blueprinter.configure do |config|
  config.method = :generate
  config.datetime_format = ->(_datetime) { "2026-01-01" }
  config.datetime_format = "%Y-%m-%d"
  config.sort_fields_by = :definition
  config.field_default = "N/A"
  config.association_default = {}
  config.deprecations = :stderror
  config.default_transformers = [CustomTransformer]
  config.custom_array_like_classes = [Array]
  config.extractor_default = Blueprinter::AutoExtractor
  config.extensions = [CustomExtension.new]
  config.if = ->(_field_name, _object, _options) { true }
  config.unless = nil
end

config = Blueprinter.configuration
config.array_like_classes.length
config.valid_callable?(:if)
config.default_extractor.extract(:id, { id: 1 }, {})
config.extensions << CustomExtension.new
config.extensions.to_a.length
config.jsonify({ id: 1 }).upcase
Blueprinter.reset_configuration!

class VehicleBlueprint < Blueprinter::Base
  identifier :id
  fields :make, :model
end

class UserBlueprint < Blueprinter::Base
  def self.include_email?(_field_name, _user, options)
    options.key?(:show_email)
  end

  identifier :uuid, name: :id, extractor: Blueprinter::AutoExtractor.new
  field :first_name
  field :email, if: :include_email?, default: "", default_if: Blueprinter::EMPTY_STRING
  field :full_name do |user, options|
    "#{options[:prefix]} #{user}"
  end
  fields :last_name, :created_at
  association :vehicles, blueprint: VehicleBlueprint, view: :default, options: { active: true }
  transform CustomTransformer

  view :normal do
    fields :first_name, :last_name
    exclude :created_at
  end

  view :extended do
    include_view :normal
    include_views :normal
    excludes :last_name, :created_at
  end
end

UserBlueprint.view?(:normal)
UserBlueprint.view_collection.view?(:extended)
UserBlueprint.view_collection[:normal].fields.keys
UserBlueprint.view_collection.fields_for(:extended).first&.skip?(:first_name, {}, {})

ref_view = UserBlueprint.reflections[:default]
if ref_view
  ref_view.name.to_sym
  ref_view.fields[:first_name]&.display_name
  ref_view.associations[:vehicles]&.blueprint
end

json_str = UserBlueprint.render({ uuid: 1, first_name: "Alice" }, view: :normal, root: :user, meta: { total: 1 })
json_str.upcase

as_hash = UserBlueprint.render_as_hash({ uuid: 1, first_name: "Alice" }, view: :extended)
as_hash.is_a?(Hash)

as_json = UserBlueprint.render_as_json([{ uuid: 1 }], view: :default)
as_json.is_a?(Array)

UserBlueprint.hashify({ uuid: 1 }, view_name: :default, local_options: {})

Blueprinter::HashExtractor.new.extract(:id, { id: 1 }, {})
Blueprinter::PublicSendExtractor.new.extract(:to_s, 1, {})
Blueprinter::BlockExtractor.new.extract(:id, 1, {}, { block: ->(obj, _opts) { obj } })
Blueprinter::AutoExtractor.new.extract(:id, { id: 1 }, {})
Blueprinter::AssociationExtractor.new.extract(:vehicles, { vehicles: [{ id: 1, make: "Honda", model: "Civic" }] }, {}, { blueprint: VehicleBlueprint })

begin
  raise Blueprinter::Errors::InvalidBlueprint, "invalid"
rescue Blueprinter::BlueprinterError => e
  e.message.upcase
end

begin
  raise Blueprinter::Errors::InvalidRoot
rescue Blueprinter::BlueprinterError => e
  e.message.upcase
end

begin
  raise Blueprinter::Errors::MetaRequiresRoot
rescue Blueprinter::BlueprinterError => e
  e.message.upcase
end
