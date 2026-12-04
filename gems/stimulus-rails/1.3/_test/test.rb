# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "pathname"
require "stimulus-rails"
require "stimulus/manifest"

Stimulus::VERSION.upcase

# @type var engine_class: singleton(Rails::Engine)
engine_class = Stimulus::Engine
Stimulus::Engine::PRECOMPILE_ASSETS.first&.upcase

controllers_path = Pathname.new("app/javascript/controllers")
controller_path = controllers_path.join("hello_controller.js")

Stimulus::Manifest.generate_from(controllers_path).first&.upcase
Stimulus::Manifest.import_and_register_controller(controllers_path, controller_path).upcase
Stimulus::Manifest.extract_controllers_from(controllers_path).first&.to_s
