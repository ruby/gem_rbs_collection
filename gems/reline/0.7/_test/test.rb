require "reline"

Reline::VERSION.upcase

Reline.completion_proc = ->(target) { %w[foo bar baz].grep(/\A#{Regexp.escape(target)}/) }
Reline.completion_proc = ->(target, preposing, postposing) { [target, preposing, postposing] }
Reline.completion_proc = proc { |target| [target] }
Reline.completion_proc = method(:Array)
Reline.completion_proc = nil
Reline.completion_proc.nil?
Reline.completion_append_character = nil
# @type var append_character: String?
append_character = Reline.completion_append_character
append_character&.upcase
Reline.completer_word_break_characters = " \t\n"
# @type var break_characters: String
break_characters = Reline.completer_word_break_characters
break_characters.size
Reline.basic_word_break_characters = " \t\n"
Reline.completer_quote_characters = "\"'"
Reline.basic_quote_characters = "\"'"
Reline.filename_quote_characters = ""
Reline.special_prefixes = "$"
Reline.completion_case_fold = true
Reline.autocompletion = true
# @type var autocompletion: bool
autocompletion = Reline.autocompletion
autocompletion.to_s
Reline.completion_quote_character&.upcase

Reline.prompt_proc = proc { |_lines| ["> "] }
Reline.auto_indent_proc = ->(lines, line_index, byte_pointer, is_newline) { lines.size + line_index + byte_pointer if is_newline }
Reline.output_modifier_proc = ->(output, complete:) { output.upcase }
Reline.dig_perfect_match_proc = ->(matched) { matched.upcase }
Reline.pre_input_hook = -> { Reline.insert_text("default") }
Reline.prompt_proc&.call(["line"])&.first
Reline.output_modifier_proc&.call("1 + 1\n", complete: true)&.upcase

Reline.emacs_editing_mode
Reline.vi_editing_mode
Reline.vi_editing_mode? || Reline.emacs_editing_mode?

# @type var line: String?
line = Reline.readline("> ", true)
line = Reline.readline(prompt: "> ", add_history: false, rprompt: "[time]")
line&.upcase

# @type var code: String?
code = Reline.readmultiline("> ", true) { |input| input.end_with?(";\n") }
code = Reline.readmultiline(prompt: "> ") { |input| !input.strip.empty? }
code&.upcase

# @type var history: Reline::History
history = Reline::HISTORY
history << "1 + 1"
history.push("a", "b")
# @type var entry: String
entry = history[0]
entry.upcase
history[0] = "2 + 2"
# @type var entries: Array[String]?
entries = history[0..1]
entries&.size
history.delete_at(0).upcase
history.to_s
history.each { |item| item.upcase }

# @type var size: [Integer, Integer]
size = Reline.get_screen_size
rows, columns = size
rows + columns

# @type var buffer: String?
buffer = Reline.line_buffer
buffer&.upcase
Reline.point = 0
# @type var point: Integer
point = Reline.point
point + 1
Reline.insert_text("abc").redisplay
Reline.delete_text
Reline.delete_text(0, 1)
Reline.delete_text(0..1)
Reline.ungetc(97)
# @type var eof: bool
eof = Reline.eof?
eof.to_s
# @type var width: Integer
width = Reline.ambiguous_width
width + 1

Reline.input = $stdin
Reline.output = $stdout

key = Reline::Key.new("a", :ed_insert, false)
# @type var matched: bool?
matched = key.match?(:ed_insert)
matched.to_s
key.char&.upcase

Reline::Face.config(:my_dialog) do |conf|
  conf.define :default, foreground: :white, background: "#333333"
  conf.define :enhanced, foreground: :black, background: :white, style: [:bold, :underlined]
  conf.define :scrollbar, style: :reset
end
# @type var escape_sequence: String?
escape_sequence = Reline::Face[:my_dialog]&.[](:default)
escape_sequence&.upcase
Reline::Face.configs[:my_dialog]
Reline::Face.truecolor?
Reline::Face.force_truecolor

config = Reline::Config.new
config.history_size = 100
# @type var loaded: Reline::Config?
loaded = config.read("inputrc")
loaded&.history_size

begin
  Reline.readline
rescue Reline::ConfigEncodingConversionError, Reline::Config::InvalidInputrc => e
  e.message
end
