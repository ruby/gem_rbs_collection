require "active_record"
require "simple_form"
require "enum_help"

# @type var version: String
version = EnumHelp::VERSION
version.upcase

# @type var label: String
label = EnumHelp::Helper.translate_enum_label("Task", :status, "active")
label.upcase

class Task < ActiveRecord::Base
  extend EnumHelp::I18n

  enum :status, { active: 0, archived: 1 }
end

class LegacyTask
  def self.statuses
    { "active" => 0, "archived" => 1 }
  end

  def status
    "active"
  end
end

# @type var defined_attr: Symbol
defined_attr = EnumHelp::Helper.define_attr_i18n_method(LegacyTask, :status)

# @type var defined_collection: Symbol
defined_collection = EnumHelp::Helper.define_collection_i18n_method(LegacyTask, :status)

defined_attr.to_s
defined_collection.to_s

# @type var enum_input_class: singleton(EnumHelp::SimpleForm::EnumInput)
enum_input_class = EnumHelp::SimpleForm::EnumInput

# @type var radio_class: singleton(EnumHelp::SimpleForm::EnumRadioButtons)
radio_class = EnumHelp::SimpleForm::EnumRadioButtons

enum_input_class.name
radio_class.name

class EnumFormBuilder < SimpleForm::FormBuilder
  prepend EnumHelp::SimpleForm::BuilderExtension

  def enum_attribute?(name)
    is_enum_attributes?(name.to_s)
  end
end

EnumFormBuilder.mappings.fetch(:enum)
EnumFormBuilder.mappings.fetch(:enum_radio_buttons)
