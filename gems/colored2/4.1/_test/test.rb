require "colored2"

# @type var colored: String
colored = "red".red
colored = "blue".red.on.blue
colored = "text".bold.underlined.cyan
colored = "No Color, then ".blue!("blue inside")
colored = "regular ".blue! { "something else".red!("red riding hood") }
colored = "count: ".green(42)
colored = "reset".no_color!
colored = "plain".plain.normal.dark.italic.reversed
colored = "line".to_eol
colored = "line".to_bol

# @type var on: String
on = "on yellow".on

# @type var string_class: singleton(String)
string_class = Colored2.decorate(String)

# @type var flag: bool
flag = Colored2.disable!
flag = Colored2.enable!
flag = Colored2.background_next!
flag = Colored2.foreground_next!
flag = Colored2.background_next?
flag = Colored2::AsciiDecorator.enabled?

# @type var codes: Hash[Symbol, Integer]
codes = Colored2::COLORS
codes = Colored2::EFFECTS
codes = Colored2::Effect.new(:bold).codes

# @type var escape: String
escape = Colored2::TextColor.new(:red).value
escape = Colored2::TextColor.new("red").value(10)
escape = Colored2::BackgroundColor.new(:blue).value
escape = Colored2::Effect.new(nil).to_s

# @type var name: Symbol | String | nil
name = Colored2::TextColor.new(:red).name
# @type var code: Integer?
code = Colored2::Effect.new(:bold).escape

decorator = Colored2::AsciiDecorator.new(12)
# @type var decorated: String
decorated = decorator.decorate(foreground: :red, effect: "bold", beginning: :on, end: :off)
decorated = decorator.decorate
decorated = Colored2::AsciiDecorator.new("\e[31mred\e[0m").un_decorate
decorated = decorator.string
