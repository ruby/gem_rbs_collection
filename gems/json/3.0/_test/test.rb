# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "json"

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
