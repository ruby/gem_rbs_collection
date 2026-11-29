require "temple"

class UpcaseFilter < Temple::Filter
  def on_static(text)
    [:static, text.upcase]
  end
end

class MyEngine < Temple::Engine
  define_options :strict, pretty: false

  use Temple::ERB::Parser
  use :Upcase, UpcaseFilter
  filter :Escapable, use_html_safe: false
  filter :MultiFlattener
  filter :StaticMerger
  use(:Identity) { |exp| exp }
  use :Merger, -> { Temple::Filters::StaticMerger }
  generator :ArrayBuffer
end

# @type var code: String
code = Temple::ERB::Engine.new.call("Hello <%= name %>!")

engine = MyEngine.new(strict: true)
output = engine.call("<%= 1 + 1 %>")
# @type var chain: Array[[Symbol, Proc]]
chain = MyEngine.chain
engine.replace(:Upcase, Temple::Filters::CodeMerger)
engine.before(:Escapable, :Validator, Temple::Filters::Validator)
debug = Temple::Filters::MultiFlattener.new
engine.after(:Escapable, :Debug, debug)
engine.remove(/Debug/)

# @type var options: Temple::OptionMap
options = MyEngine.options
MyEngine.set_options(strict: false)
# @type var valid: bool
valid = options.valid_key?(:strict)
# @type var engine_options: Temple::ImmutableMap
engine_options = engine.options
engine_options[:strict]
# @type var hash: Hash[untyped, untyped]
hash = engine_options.to_hash

# @type var thread_result: Integer
thread_result = MyEngine.with_options(strict: true) { 42 }

exp = [:multi, [:static, "a"], [:static, "b"], [:dynamic, "c"]]
# @type var filtered: Temple::sexp
filtered = Temple::Filters::StaticMerger.new.call(exp)
# @type var ruby: String
ruby = Temple::Generators::StringBuffer.new(buffer: "_out").call(filtered)
# @type var erb: String
erb = Temple::Generators::ERB.new.call(filtered)

# @type var html: Temple::sexp
html = Temple::HTML::Fast.new(format: :html).call([:html, :tag, "br", [:html, :attrs]])
# @type var pretty: Temple::sexp
pretty = Temple::HTML::Pretty.new.call([:html, :doctype, "5"])

# @type var escaped: String
escaped = Temple::Utils.escape_html("<a>")
# @type var name: String
name = Temple::Utils.unique_name
# @type var empty: bool
empty = Temple::Utils.empty_exp?([:multi, [:newline]])

# @type var matched: bool
matched = Temple::Grammar.match?([:static, "x"])
Temple::Grammar.validate!([:multi])

# @type var parts: Array[[:static | :dynamic, String]]
parts = Temple::Filters::StringSplitter.compile('"a#{b}"')

# @type var template_class: singleton(Temple::Templates::Tilt)
template_class = Temple::Templates::Tilt(MyEngine)
# @type var rendered: String
rendered = Temple::ERB::Template.new { "<%= 1 + 2 %>" }.render
