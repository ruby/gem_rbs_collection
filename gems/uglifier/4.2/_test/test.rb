require "stringio"
require "uglifier"

source = "function add(first, second) { return first + second; }\nadd(1, 2);"

# @type var minified: String
minified = Uglifier.compile(source)
minified.upcase

# @type var without_mangle: String
without_mangle = Uglifier.compile(source, mangle: false, output: { comments: :none })
without_mangle.upcase

# @type var from_io: String
from_io = Uglifier.compile(StringIO.new(source), harmony: true)
from_io.upcase

# @type var pair: [String, String]
pair = Uglifier.compile_with_map(source)
code, map = pair
code.upcase
map.upcase

# @type var named_pair: [String, String]
named_pair = Uglifier.compile_with_map(StringIO.new(source), source_map: { filename: "add.js" })
named_pair.first.upcase

options = { compress: { drop_console: true }, harmony: false }
# @type var uglifier: Uglifier
uglifier = Uglifier.new(options)
uglifier = Uglifier.new

# @type var compiled: String
compiled = uglifier.compile(source)
compiled.upcase

# @type var compressed: String
compressed = uglifier.compress(StringIO.new(source))
compressed.upcase

# @type var instance_pair: [String, String]
instance_pair = uglifier.compile_with_map(source)
instance_pair.last.upcase

begin
  Uglifier.compile("let x = ;")
rescue Uglifier::Error => e
  e.message.upcase
end

# @type var version: String
version = Uglifier::VERSION
version.upcase

# @type var defaults: Hash[Symbol, untyped]
defaults = Uglifier::DEFAULTS
defaults.key?(:output)

Uglifier::EXTRA_OPTIONS.first
Uglifier::SourcePath.upcase
