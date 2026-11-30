require "nokogiri"
require "stringio"

html = "<html><head><title>T</title><meta charset='UTF-8'></head><body><p>hi</p></body></html>"

# HTML4 parsing
# @type var doc: Nokogiri::HTML4::Document
doc = Nokogiri::HTML4.parse(html)
doc = Nokogiri::HTML4::Document.parse(html, nil, "UTF-8", Nokogiri::XML::ParseOptions::DEFAULT_HTML)
doc = Nokogiri::HTML4::Document.parse(StringIO.new(html), url: "http://example.com/", encoding: "UTF-8")
doc = Nokogiri::HTML4::Document.parse(html) { |config| config.strict }
doc = Nokogiri::HTML::Document.parse(html, options: Nokogiri::XML::ParseOptions.new.recover)
doc = Nokogiri::HTML4::Document.new
doc = Nokogiri::HTML4::Document.read_memory(html, nil, "UTF-8", Nokogiri::XML::ParseOptions::DEFAULT_HTML)
doc = Nokogiri::HTML4::Document.read_io(StringIO.new(html), nil, nil, Nokogiri::XML::ParseOptions::DEFAULT_HTML)

doc = Nokogiri::HTML4.parse(html)
# @type var maybe_string: String?
maybe_string = doc.title
maybe_string = doc.meta_encoding
# @type var string: String
string = doc.meta_encoding = "UTF-8"
string = doc.serialize
string = doc.serialize(save_with: Nokogiri::XML::Node::SaveOptions::DEFAULT_HTML)
string = doc.serialize(encoding: "UTF-8") { |config| config.format }
# @type var title_result: String | Nokogiri::XML::Node
title_result = doc.send(:title=, "New title")
# @type var type: Integer
type = doc.type
# @type var doctype: Symbol
doctype = doc.xpath_doctype

# HTML4 fragments
# @type var fragment: Nokogiri::HTML4::DocumentFragment
fragment = Nokogiri::HTML4.fragment("<p>a</p>")
fragment = Nokogiri::HTML4::DocumentFragment.parse("<p>a</p>", "UTF-8")
fragment = Nokogiri::HTML4::DocumentFragment.parse(StringIO.new("<p>a</p>"), encoding: "UTF-8", options: Nokogiri::XML::ParseOptions::DEFAULT_HTML)
fragment = Nokogiri::HTML4::DocumentFragment.parse("<p>a</p>") { |config| config.huge }
fragment = doc.fragment("<b>x</b>")
fragment = doc.fragment

# HTML4 builder
# @type var builder: Nokogiri::HTML4::Builder
builder = Nokogiri::HTML4::Builder.new { |b| b }
string = builder.to_html

# Element and entity descriptions
# @type var description: Nokogiri::HTML4::ElementDescription?
description = Nokogiri::HTML4::ElementDescription["div"]
if description
  # @type var flag: bool
  flag = description.block?
  flag = description.inline?
  flag = description.empty?
  flag = description.deprecated?
  flag = description.implied_start_tag?
  flag = description.implied_end_tag?
  flag = description.save_end_tag?
  string = description.name
  string = description.description
  string = description.to_s
  string = description.inspect
  maybe_string = description.default_sub_element
  # @type var names: Array[String]
  names = description.sub_elements
  names = description.optional_attributes
  names = description.deprecated_attributes
  names = description.required_attributes
end

# @type var codepoint: Integer?
codepoint = Nokogiri::HTML4::NamedCharacters["amp"]
# @type var entity: Nokogiri::HTML4::EntityDescription?
entity = Nokogiri::HTML4::NamedCharacters.get("amp")
entity = Nokogiri::HTML4::EntityDescription.new(38, "amp", "ampersand")
if entity
  # @type var value: Integer
  value = entity.value
  string = entity.name
  string = entity.description
end

# HTML4 SAX
handler = Nokogiri::XML::SAX::Document.new
# @type var sax_parser: Nokogiri::HTML4::SAX::Parser
sax_parser = Nokogiri::HTML4::SAX::Parser.new(handler)
# @type var push_parser: Nokogiri::HTML4::SAX::PushParser
push_parser = Nokogiri::HTML4::SAX::PushParser.new(handler, nil, "UTF-8")
push_parser = push_parser.write("<p>")
push_parser = push_parser << "x</p>"
push_parser = push_parser.finish
# @type var sax_document: Nokogiri::XML::SAX::Document
sax_document = push_parser.document

# HTML5 parsing
# @type var doc5: Nokogiri::HTML5::Document
doc5 = Nokogiri::HTML5.parse(html)
doc5 = Nokogiri::HTML5::Document.parse(html, "http://example.com/", Encoding::UTF_8, max_errors: 10)
doc5 = Nokogiri::HTML5::Document.parse(StringIO.new(html), encoding: "UTF-8") { |options| options[:max_tree_depth] = 100 }
doc5 = Nokogiri::HTML5::Document.read_memory(html, url: "http://example.com/")
doc5 = Nokogiri::HTML5::Document.read_io(StringIO.new(html))
# @type var quirks_mode: Integer?
quirks_mode = doc5.quirks_mode
maybe_string = doc5.url
doctype = doc5.xpath_doctype
quirks_mode = Nokogiri::HTML5::QuirksMode::NO_QUIRKS

# HTML5 fragments
# @type var fragment5: Nokogiri::HTML5::DocumentFragment
fragment5 = Nokogiri::HTML5.fragment("<td>a</td>", context: "tr")
fragment5 = Nokogiri::HTML5::DocumentFragment.parse("<p>a</p>", Encoding::UTF_8, { max_errors: 1 })
fragment5 = doc5.fragment("<p>a</p>")
# @type var errors: Array[Nokogiri::XML::SyntaxError]
errors = fragment5.errors
quirks_mode = fragment5.quirks_mode
doc5 = fragment5.document
string = fragment5.serialize

# HTML5::Node, prepended to every node
node = doc5.root
if node
  string = node.inner_html
  # @type var sio: StringIO
  sio = node.write_to(StringIO.new, encoding: "UTF-8")
  # @type var node_fragment: Nokogiri::XML::DocumentFragment
  node_fragment = node.fragment("<b>x</b>")
end

# HTML5 builder and Gumbo limits
# @type var builder5: Nokogiri::HTML5::Builder
builder5 = Nokogiri::HTML5::Builder.new { |b| b }
string = builder5.to_html
# @type var limit: Integer
limit = Nokogiri::Gumbo::DEFAULT_MAX_ERRORS
limit = Nokogiri::Gumbo::DEFAULT_MAX_ATTRIBUTES
limit = Nokogiri::Gumbo::DEFAULT_MAX_TREE_DEPTH
