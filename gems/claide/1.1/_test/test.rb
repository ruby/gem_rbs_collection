require "claide"

class BeverageMaker < CLAide::Command
  self.abstract_command = true
  self.command = "beverage-maker"
  self.version = "1.0.0"
  self.summary = "Make delicious beverages."
  self.description = "Make delicious beverages from the comfort of your terminal."
  self.plugin_prefixes = %w[beverage]

  def self.options
    [["--no-milk", "Don't add milk"]].concat(super)
  end

  class Tea < BeverageMaker
    self.summary = "Drink some tea."
    self.arguments = [
      CLAide::Argument.new("FLAVOR", true),
      CLAide::Argument.new(%w[SUGAR HONEY], false, true)
    ]

    option "--sweetener=NAME", "Use one of the available sweeteners"

    def initialize(argv)
      @flavor = argv.shift_argument
      @milk = argv.flag?("milk", true)
      @sweetener = argv.option("sweetener")
      super
    end

    def validate!
      super
      help! "A flavor argument is required." unless @flavor
    end

    def run
      puts "Making #{@flavor} tea".ansi.green
    end
  end
end

CLAide::VERSION.upcase

# @type var command: BeverageMaker
command = BeverageMaker.parse(%w[tea green --no-milk])
command.validate!
command.verbose? || command.ansi_output? || command.help? || command.invoked_as_default?

# @type var handled: bool
handled = command.handle_root_options(CLAide::ARGV.new(%w[--version]))

BeverageMaker.run(%w[tea green])
BeverageMaker::Tea.invoke("green", "--no-milk")

# @type var full_command: String
full_command = BeverageMaker::Tea.full_command
full_command = BeverageMaker::Tea.command

# @type var banner: String
banner = BeverageMaker.banner
banner = CLAide::Command::Banner.new(BeverageMaker).formatted_banner

# @type var subcommand: singleton(CLAide::Command)?
subcommand = BeverageMaker.find_subcommand("tea")

# @type var options: Array[Array[String]]
options = BeverageMaker::Tea.options

# @type var arguments: Array[CLAide::Argument]
arguments = BeverageMaker::Tea.arguments
arguments.first&.names
arguments.first&.required?
arguments.first&.repeatable?

# @type var prefixes: Array[String]
prefixes = BeverageMaker.plugin_prefixes

# @type var abstract: bool?
abstract = BeverageMaker.abstract_command?

# @type var ansi_output: bool
ansi_output = BeverageMaker.ansi_output?

begin
  BeverageMaker.help!("Unknown flavor")
rescue CLAide::Help => e
  # @type var message: String
  message = e.message
  # @type var status: Integer
  status = e.exit_status
end

argv = CLAide::ARGV.new(["tea", "--no-milk", "--sweetener=honey", "white"])

# @type var argument: String?
argument = argv.shift_argument

# @type var flag: bool?
flag = argv.flag?("milk")
# @type var flag_with_default: bool
flag_with_default = argv.flag?("milk", true)

# @type var option: String?
option = argv.option("sweetener")
# @type var option_with_default: String
option_with_default = argv.option("sweetener", "sugar")

# @type var all_options: Array[String]
all_options = argv.all_options("ignore")

# @type var remaining: Array[String]
remaining = argv.arguments
remaining = argv.remainder
remaining = argv.arguments!

# @type var parsed_options: Hash[String, String | bool]
parsed_options = argv.options

# @type var empty: bool
empty = argv.empty?

CLAide::ANSI.disabled = true

# @type var escaped: CLAide::ANSI::StringEscaper
escaped = "example".ansi.yellow.on_red.bold
escaped = "example".ansi.apply(:red, :underline)

# @type var sequence: String
sequence = CLAide::ANSI::Graphics.foreground_color(:red)
sequence = CLAide::ANSI::Cursor.move_cursor(-1, 2)

class TeaError < StandardError
  include CLAide::InformativeError
end

TeaError.new("No tea left").exit_status = 2
