# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "colorize"
require "colorized_string"

# Version and error classes
Colorize::VERSION.upcase

begin
  raise Colorize::ColorAlreadyExist, "already exists"
rescue Colorize::ColorAlreadyExist => e
  # @type var already_err: StandardError
  already_err = e
  already_err.message.upcase
end

begin
  raise Colorize::ColorDontExist, "does not exist"
rescue Colorize::ColorDontExist => e
  # @type var missing_err: StandardError
  missing_err = e
  missing_err.message.upcase
end

# Class methods on String
String.enable_readline_support
String.enable_readline_support(true)
String.enable_readline_support(false)
String.enable_readline_support(nil)
String.enable_readline_support = true
String.enable_readline_support = false

String.disable_colorization
String.disable_colorization(true)
String.disable_colorization(false)
String.disable_colorization = false

String.prevent_colors
String.prevent_colors(true)
String.prevent_colors(false)
String.prevent_colors = false

String.colors.first&.to_sym
String.modes.first&.to_sym
String.color_samples.first&.to_sym
String.color_codes[:red]&.+(1)
String.mode_codes[:bold]&.+(1)
String.color_exist?(:red)

String.add_color_alias(:extra_blue, :light_blue).first&.first&.to_sym
String.add_color_alias(extra_green: :light_green).first&.last&.to_sym
String.add_color_alias({ extra_red: :light_red, extra_cyan: :light_cyan }).length

# Instance methods on String
# @type var colored: String
colored = "hello".colorize(:blue)
colored = "hello".colorize(color: :light_blue, background: :red, mode: :bold)
colored = "hello".colorize({ color: :red })
# @type var opts: Hash[Symbol, Symbol?]
opts = { color: :green, background: nil }
colored = "hello".colorize(opts)
colored.uncolorize.upcase
colored.colorized? && true

# Color, background, and mode methods on String
"hi".black.red.green.yellow.blue.magenta.cyan.white
    .light_black.light_red.light_green.light_yellow
    .light_blue.light_magenta.light_cyan.light_white
    .grey.gray
    .on_black.on_red.on_green.on_yellow.on_blue.on_magenta.on_cyan.on_white
    .on_light_black.on_light_red.on_light_green.on_light_yellow
    .on_light_blue.on_light_magenta.on_light_cyan.on_light_white
    .on_grey.on_gray
    .bold.dim.italic.underline.blink.blink_slow.blink_fast
    .invert.hide.strike.double_underline.reveal.overlined
    .uncolorize.upcase

# ColorizedString preserves its type through chaining
# @type var cs: ColorizedString
cs = ColorizedString["hello"]
cs = ColorizedString.new("hello")
cs = cs.colorize(:red).on_blue.underline.uncolorize
cs.colorized?
ColorizedString.colors.first&.to_sym
ColorizedString.disable_colorization = false
ColorizedString.add_color_alias(:custom_yellow, :yellow)
