require "nokogiri"
require "stringio"

xml = %(<?xml version="1.0"?><root xmlns:noko="http://nokogiri.org/ns" id="1"><?pi data?><noko:child>text</noko:child></root>)

# ParseOptions
# @type var options: Nokogiri::XML::ParseOptions
options = Nokogiri::XML::ParseOptions.new
options = Nokogiri::XML::ParseOptions.new(Nokogiri::XML::ParseOptions::DEFAULT_XML)
options = options.recover.noent.nonet.big_lines.nobig_lines.strict
options = options.default_schema.nodefault_schema.default_xslt.nodefault_xslt.huge.nohuge

# @type var flag: bool
flag = options.recover?
flag = options.strict?
flag = options.big_lines?
flag = options.default_xslt?
flag = options == Nokogiri::XML::ParseOptions::STRICT

# @type var integer: Integer
integer = options.options
integer = options.to_i
integer = options.options = Nokogiri::XML::ParseOptions::DEFAULT_SCHEMA

# @type var string: String
string = options.inspect

# ProcessingInstruction and Text
document = Nokogiri::XML(xml)

# @type var pi: Nokogiri::XML::ProcessingInstruction
pi = Nokogiri::XML::ProcessingInstruction.new(document, "target", "content")

# @type var text: Nokogiri::XML::Text
text = Nokogiri::XML::Text.new("hello", document)
text = Nokogiri::XML::Text.new("hello", document) { |node| node.content = "world" }
text.content = "again"

# Reader
# @type var reader: Nokogiri::XML::Reader
reader = Nokogiri::XML::Reader.new(xml)
reader = Nokogiri::XML::Reader.new(StringIO.new(xml), url: "http://example.com/", encoding: "UTF-8")
reader = Nokogiri::XML::Reader.new(xml, nil, nil, Nokogiri::XML::ParseOptions::DEFAULT_XML)
reader = Nokogiri::XML::Reader.new(xml) { |config| config.nonet }
reader = Nokogiri::XML::Reader.from_memory(xml)
reader = Nokogiri::XML::Reader.from_io(StringIO.new(xml), nil, "UTF-8", 0)

reader.each do |node|
  # @type var name: String?
  name = node.name
  name = node.local_name
  name = node.prefix
  name = node.namespace_uri
  name = node.value
  name = node.attribute("id")
  name = node.attribute_at(0)
  name = node.inner_xml
  name = node.outer_xml

  # @type var attributes: Hash[String, String?]
  attributes = node.attributes

  # @type var attribute_hash: Hash[String, String?]?
  attribute_hash = node.attribute_hash
  attribute_hash = node.namespaces

  integer = node.depth
  integer = node.node_type
  integer = node.attribute_count
  flag = node.attributes?
  flag = node.empty_element?
  flag = node.self_closing?
  flag = node.value?
end

# @type var errors: Array[Nokogiri::XML::SyntaxError]
errors = reader.errors

# @type var read: Nokogiri::XML::Reader?
read = Nokogiri::XML::Reader.new(xml).read

# Schema and RelaxNG
xsd = %(<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema"><xs:element name="root"/></xs:schema>)
rng = %(<element name="root" xmlns="http://relaxng.org/ns/structure/1.0"><empty/></element>)

# @type var schema: Nokogiri::XML::Schema
schema = Nokogiri::XML::Schema.new(xsd)
schema = Nokogiri::XML::Schema.new(xsd, Nokogiri::XML::ParseOptions.new.nononet)
schema = Nokogiri::XML::Schema.read_memory(xsd, parse_options: Nokogiri::XML::ParseOptions::DEFAULT_SCHEMA)
schema = Nokogiri::XML::Schema.from_document(Nokogiri::XML(xsd))
errors = schema.errors

# @type var validation: Array[Nokogiri::XML::SyntaxError | String]
validation = schema.validate(document)
flag = schema.valid?(document)

# @type var relax_ng: Nokogiri::XML::RelaxNG
relax_ng = Nokogiri::XML::RelaxNG.new(rng)
relax_ng = Nokogiri::XML::RelaxNG.read_memory(rng, options: Nokogiri::XML::ParseOptions::DEFAULT_SCHEMA)
relax_ng = Nokogiri::XML::RelaxNG.from_document(Nokogiri::XML(rng))
validation = relax_ng.validate(Nokogiri::XML("<root/>"))

# SAX
# @type var sax: Nokogiri::XML::SAX::Parser
sax = Nokogiri::XML::SAX::Parser.new(Nokogiri::XML::SAX::Document.new)
sax = Nokogiri::XML::SAX::Parser.new(Nokogiri::XML::SAX::Document.new, Encoding::UTF_8)

# @type var parsed: nil
parsed = sax.parse(xml)
parsed = sax.parse(StringIO.new(xml)) { |context| context.recovery = true }
parsed = sax.parse_memory(xml, "UTF-8")
parsed = sax.parse_io(StringIO.new(xml), Encoding::UTF_8) { |context| context.replace_entities = false }

# @type var context: Nokogiri::XML::SAX::ParserContext
context = Nokogiri::XML::SAX::ParserContext.new(xml)
context = Nokogiri::XML::SAX::ParserContext.memory(xml, "UTF-8")
context = Nokogiri::XML::SAX::ParserContext.io(StringIO.new(xml), Encoding::UTF_8)
flag = context.recovery
flag = context.replace_entities
parsed = context.parse_with(sax)

# @type var line: Integer?
line = context.line
line = context.column

# @type var push: Nokogiri::XML::SAX::PushParser
push = Nokogiri::XML::SAX::PushParser.new(Nokogiri::XML::SAX::Document.new)
push = push << "<root>"
push = push.write("</root>", true)
push = push.finish
integer = push.options
flag = push.replace_entities

# @type var attribute: Nokogiri::XML::SAX::Parser::Attribute
attribute = Nokogiri::XML::SAX::Parser::Attribute.new("id", nil, nil, "1")
string = attribute.localname
string = attribute.value

# @type var prefix: String?
prefix = attribute.prefix
prefix = attribute.uri

# SyntaxError
# @type var error: Nokogiri::XML::SyntaxError?
error = Nokogiri::XML::SyntaxError.aggregate(Nokogiri::XML("<root>").errors)
if error
  string = error.to_s
  flag = error.error?
  line = error.line
  prefix = error.path
end

# XPathContext
# @type var xpath_context: Nokogiri::XML::XPathContext
xpath_context = Nokogiri::XML::XPathContext.new(document)
xpath_context = xpath_context.register_ns("noko", "http://nokogiri.org/ns")
xpath_context = xpath_context.register_variable("name", "child")
xpath_context.register_namespaces({ "xmlns:noko" => "http://nokogiri.org/ns" })
xpath_context.register_variables({ name: "child" })

# @type var result: Nokogiri::XML::NodeSet | String | Float | bool
result = xpath_context.evaluate("//noko:child")
result = xpath_context.evaluate("count(//*)")

string = Nokogiri::XML::XPath::GLOBAL_SEARCH_PREFIX
