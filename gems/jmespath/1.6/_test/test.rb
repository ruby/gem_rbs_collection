require "jmespath"
require "pathname"
require "stringio"

data = { "foo" => { "bar" => [1, 2, 3] } }

JMESPath.search("foo.bar[0]", data)
JMESPath.search("foo.bar", data, disable_visit_errors: true)
JMESPath.search("foo.bar", data, cache_expressions: false)
JMESPath.search("foo.bar", data, parser: JMESPath::Parser.new)
JMESPath.search("foo.bar", data, { disable_visit_errors: true })
options = { cache_expressions: false } #: Hash[Symbol, untyped]
JMESPath.search("foo.bar", data, options)
JMESPath.search("[0]", [1, 2, 3])
JMESPath.search("foo", StringIO.new('{"foo": 1}'))
JMESPath.search("foo", Pathname.new("data.json"))

JMESPath.load_json("data.json")
JMESPath.load_json(Pathname.new("data.json"))

# @type var runtime: JMESPath::Runtime
runtime = JMESPath::Runtime.new
runtime.search("foo.bar", data)
# @type var parser: JMESPath::Parser | JMESPath::CachingParser
parser = JMESPath::Runtime.new(cache_expressions: false).parser
parser.parse("foo.bar")
JMESPath::Runtime.new(parser: JMESPath::Parser.new).search("foo", data)
JMESPath::Runtime.new(parser: JMESPath::CachingParser.new).search("foo", data)
JMESPath::Runtime.new(disable_visit_errors: true)
JMESPath::Runtime.new(options)

# @type var plain_parser: JMESPath::Parser
plain_parser = JMESPath::Parser.new(disable_visit_errors: true)
plain_parser.parse("foo")
JMESPath::Parser.new(options)

# @type var caching_parser: JMESPath::CachingParser
caching_parser = JMESPath::CachingParser.new(parser: plain_parser)
caching_parser.parse("foo")
JMESPath::CachingParser.new(disable_visit_errors: true)
JMESPath::CachingParser.new(options)

# @type var version: String
version = JMESPath::VERSION
version.upcase

begin
  JMESPath.search("foo[", data)
rescue JMESPath::Errors::SyntaxError => e
  # @type var error: JMESPath::Errors::Error
  error = e
  error.message
rescue JMESPath::Errors::Error => e
  e.message
end

# @type var errors: Array[singleton(JMESPath::Errors::Error)]
errors = [
  JMESPath::Errors::RuntimeError,
  JMESPath::Errors::InvalidTypeError,
  JMESPath::Errors::InvalidValueError,
  JMESPath::Errors::InvalidArityError,
  JMESPath::Errors::UnknownFunctionError
]
errors.each { |klass| klass.new("message") }
