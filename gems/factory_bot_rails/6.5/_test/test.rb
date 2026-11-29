require "factory_bot_rails"
require "factory_bot_rails/version"

class TestValidator
  def validate!(payload)
    payload[:name]
  end
end

FactoryBotRails::VERSION.upcase

# @type var paths: FactoryBotRails::DefinitionFilePaths
paths = FactoryBotRails::DefinitionFilePaths.new(["spec/factories", Pathname.new("test/factories")])
# @type var files: Array[String]
files = paths.files
# @type var directories: Hash[String, Array[Symbol]]
directories = paths.directories
paths.any?
files.first
directories.keys

validator = FactoryBotRails::FactoryValidator.new
validator = FactoryBotRails::FactoryValidator.new(TestValidator.new)
validator = FactoryBotRails::FactoryValidator.new([TestValidator.new])
# @type var validators: Array[FactoryBotRails::FactoryValidator::_Validator]
validators = validator.add_validator(TestValidator.new)
validators.size
validator.run

# @type var reloaders: Array[untyped]?
reloaders = FactoryBotRails::Reloader.new(Rails.application).run
reloaders&.size

generator = FactoryBotRails::Generator.new(FactoryBotRails::Railtie.config)
# @type var options: Hash[Symbol, untyped]?
options = generator.run
options&.keys
generator.generator.new(Rails.application.config.generators).run
generator.factory_bot_disabled?
# @type var rails_options: Hash[Symbol, untyped]
rails_options = generator.rails_options
rails_options[:test_framework]
generator.test_framework

FactoryBotRails::Generators::NullGenerator.new(Rails.application.config.generators).run
# @type var fixture_options: Hash[Symbol, untyped]
fixture_options = FactoryBotRails::Generators::RSpecGenerator.new(Rails.application.config.generators).run
fixture_options = FactoryBotRails::Generators::NonRSpecGenerator.new(Rails.application.config.generators).run
fixture_options[:fixture_replacement]
