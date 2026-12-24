# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "json"
require "pathname"
require "stringio"

# Parsing
hash = JSON.parse('{"a": 1}')
JSON.parse('{"a": 1}', symbolize_names: true)
JSON.parse!('{"a": 1}')
JSON.load('{"a": 1}')
JSON.load('{"a": 1}', nil, allow_nan: true)
JSON.load('[1, 2]', ->(value) { value })
JSON.unsafe_load('{"a": 1}')
JSON['{"a": 1}']

# Generating
json = JSON.generate(hash)
JSON.generate({ "a" => 1 }, { indent: "  " })
JSON.pretty_generate([1, 2, 3])
JSON.dump({ "a" => 1 })
JSON["a" => 1]
JSON(json)
{ "a" => [1, 2.0, nil, true, "x"] }.to_json
1.to_json
"str".to_json

# JSON::Coder and JSON::Fragment
coder = JSON::Coder.new { |obj, _is_key| String(obj) }
coder.dump({ "time" => Time.now })
coder.load("[1, 2]")
JSON::Fragment.new("[1, 2]").to_json

# Errors
begin
  JSON.parse("{")
rescue JSON::ParserError => error
  error.line
  error.column
  error.json_path
end

# Options and nil
JSON.parse('{"a": 1}', object_class: Hash, array_class: Array, on_load: ->(value) { value })
JSON.load(nil)
JSON.load("", nil, allow_blank: true)
JSON.load("[1, 2]", :to_s)
JSON.load_file(Pathname("a.json")) if File.exist?("a.json")
JSON.generate([1], JSON::State.new(indent: "  "))
JSON.generate([1], nil)
JSON.pretty_generate([1], space: " ").lines
JSON([1], JSON::State.new)

# JSON.dump
JSON.dump([1], indent: "  ").lines
JSON.dump([1], 10).lines
JSON.dump([1], nil, 10, strict: true).lines
JSON.dump([1], StringIO.new).string
JSON.dump([1], StringIO.new, strict: true).string
JSON.dump([1], StringIO.new, 10, strict: true).string

# JSON::State
state = JSON::State.new(indent: "  ")
state.space = " "
state.object_nl = "\n"
state.array_nl = nil
state.sort_keys = true
state.sort_keys = ->(object) { object }
state.as_json = ->(object, _is_key) { String(object) }
state.max_nesting = 10
state.ascii_only = true
state.strict? && state.script_safe?
state.configure(allow_nan: true).allow_nan?
state.merge({ depth: 0 }).depth.succ
state.to_h.fetch(:indent)
state.generate([1, 2]).lines
state.generate([1, 2], StringIO.new).string
JSON::State.from_state(nil).indent.empty?

# JSON::Parser
JSON::Parser.new("[1, 2]", symbolize_names: true).source.lines
JSON::Parser.new("[1, 2]").parse
JSON::Parser.parse("[1, 2]", nil)

# JSON::ResumableParser
parser = JSON::ResumableParser.new(symbolize_names: true)
parser << '{"a": 1}' << ' [1, 2'
parser.value if parser.parse
parser.parse
parser.partial_value if parser.partial_value?
parser.rest.lines
parser.parsed_bytes.succ
parser.clear.empty? && parser.eos?

# JSON::Fragment.[]
JSON::Fragment["[1, 2]"].json.lines
