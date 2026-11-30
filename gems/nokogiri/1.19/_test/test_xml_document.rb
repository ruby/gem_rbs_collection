require "nokogiri"
require "stringio"

xml = <<~XML
  <?xml version="1.0"?>
  <!DOCTYPE root [
  <!ELEMENT root (child|other)*>
  <!ATTLIST root kind (a|b) "a">
  <!ENTITY greeting "hello">
  ]>
  <root xmlns:noko="http://nokogiri.org/ns" kind="a"><child>text</child></root>
XML

# Parsing
# @type var doc: Nokogiri::XML::Document
doc = Nokogiri::XML.parse(xml)
doc = Nokogiri::XML.parse(xml, nil, "UTF-8", Nokogiri::XML::ParseOptions::DEFAULT_XML)
doc = Nokogiri::XML.parse(StringIO.new(xml), url: "http://example.com/", options: Nokogiri::XML::ParseOptions.new.recover)
doc = Nokogiri::XML.parse(xml) { |config| config.dtdload }
doc = Nokogiri::XML::Document.parse(xml, encoding: "UTF-8") { |config| config.strict }
doc = Nokogiri::XML::Document.new
doc = Nokogiri::XML::Document.new("1.0")
doc = Nokogiri::XML::Document.read_memory(xml, nil, nil, Nokogiri::XML::ParseOptions::DEFAULT_XML)
doc = Nokogiri::XML::Document.read_io(StringIO.new(xml), nil, nil, Nokogiri::XML::ParseOptions::DEFAULT_XML)
doc = doc.dup
doc = doc.clone(0)
doc = doc.document
doc = doc.slop!
doc = doc.remove_namespaces!
doc = Nokogiri::XML::Document.parse(xml)

# @type var fragment: Nokogiri::XML::DocumentFragment
fragment = Nokogiri::XML.fragment("<a/><b/>")
fragment = Nokogiri::XML.fragment("<a/>") { |config| config.recover }
fragment = Nokogiri::XML::DocumentFragment.parse("<a/>", options: Nokogiri::XML::ParseOptions::DEFAULT_XML)
fragment = Nokogiri::XML::DocumentFragment.new(doc, "<a/>", doc.root)
fragment = doc.fragment("<a/>")
fragment = doc.fragment
fragment = fragment.fragment("<c/>")
fragment = fragment.dup

# Validators and readers
schema_source = <<~XSD
  <xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">
    <xs:element name="root" type="xs:string"/>
  </xs:schema>
XSD
# @type var schema: Nokogiri::XML::Schema
schema = Nokogiri::XML::Schema(schema_source)
schema = Nokogiri::XML::Schema(schema_source, Nokogiri::XML::ParseOptions.new.recover)
relax_ng_source = <<~RNG
  <element name="root" xmlns="http://relaxng.org/ns/structure/1.0"><text/></element>
RNG
# @type var relax_ng: Nokogiri::XML::RelaxNG
relax_ng = Nokogiri::XML::RelaxNG(relax_ng_source)
# @type var reader: Nokogiri::XML::Reader
reader = Nokogiri::XML::Reader(xml)
reader = Nokogiri::XML::Reader(xml, encoding: "UTF-8") { |config| config.noent }

# Document
# @type var root: Nokogiri::XML::Element?
root = doc.root
# @type var maybe_string: String?
maybe_string = doc.encoding
maybe_string = doc.version
maybe_string = doc.url
# @type var string: String
string = doc.encoding = "UTF-8"
string = doc.name
string = doc.canonicalize
string = doc.canonicalize(Nokogiri::XML::XML_C14N_EXCLUSIVE_1_0, ["noko"], true)
string = doc.canonicalize { |node, parent| node.is_a?(Nokogiri::XML::Node) && !parent.nil? }
string = doc.to_xml
# @type var namespaces: Hash[String, String]
namespaces = doc.namespaces
namespaces = doc.collect_namespaces
# @type var errors: Array[Nokogiri::XML::SyntaxError]
errors = doc.errors
# @type var maybe_errors: Array[Nokogiri::XML::SyntaxError]?
maybe_errors = doc.validate
# @type var inherit: bool
inherit = doc.namespace_inheritance
inherit = doc.namespace_inheritance = true
# @type var doctype: Symbol
doctype = doc.xpath_doctype
# @type var keys: Hash[Symbol, Nokogiri::XML::Element?]
keys = doc.deconstruct_keys([:root])

# @type var element: Nokogiri::XML::Element
element = doc.create_element("div")
element = doc.create_element("div", "contents", { "class" => "container" }) { |e| e["id"] = "x" }
# @type var text: Nokogiri::XML::Text
text = doc.create_text_node("hello") { |t| t.content }
# @type var cdata: Nokogiri::XML::CDATA
cdata = doc.create_cdata("<hello>")
cdata = Nokogiri::XML::CDATA.new(doc, "<hello>")
# @type var comment: Nokogiri::XML::Comment
comment = doc.create_comment("hello") { |c| c.content }
comment = Nokogiri::XML::Comment.new(element, "hello")
# @type var entity: Nokogiri::XML::EntityDecl
entity = doc.create_entity("name", Nokogiri::XML::EntityDecl::INTERNAL_GENERAL, nil, nil, "value")
entity = Nokogiri::XML::EntityDecl.new("other", doc)
# @type var node: Nokogiri::XML::Node
node = doc.add_child(Nokogiri::XML::Comment.new(doc, "added"))
# @type var maybe_node: Nokogiri::XML::Node?
maybe_node = doc.root = Nokogiri::XML::Node.new("root", doc)
maybe_node = doc.root = element

# DocumentFragment
string = fragment.to_s
string = fragment.to_html
string = fragment.to_xml
string = fragment.serialize
string = fragment.name
# @type var node_set: Nokogiri::XML::NodeSet
node_set = fragment.css("a")
node_set = fragment.search("a", "//b")
# @type var nodes: Array[Nokogiri::XML::Node]
nodes = fragment.deconstruct
errors = fragment.errors
# @type var parse_options: Nokogiri::XML::ParseOptions?
parse_options = fragment.parse_options

# Attr and Namespace
# @type var attr: Nokogiri::XML::Attr
attr = Nokogiri::XML::Attr.new(doc, "kind")
maybe_string = attr.value = "b"
# @type var attr_keys: Hash[Symbol, String | Nokogiri::XML::Namespace | nil]
attr_keys = attr.deconstruct_keys([:name, :value])
doc = Nokogiri::XML::Document.parse(xml)
# @type var namespace_list: Array[Nokogiri::XML::Namespace]
namespace_list = doc.root&.namespace_definitions || []
namespace_list.each do |namespace|
  string = namespace.href
  maybe_string = namespace.prefix
  # @type var namespace_document: Nokogiri::XML::Document?
  namespace_document = namespace.document
  # @type var namespace_keys: Hash[Symbol, String?]
  namespace_keys = namespace.deconstruct_keys(nil)
end

# DTD and declarations
# @type var dtd: Nokogiri::XML::DTD?
dtd = doc.internal_subset
if dtd
  # @type var attribute_decls: Hash[String, Nokogiri::XML::AttributeDecl]
  attribute_decls = dtd.attributes
  attribute_decls = dtd.each { |name, decl| decl.enumeration }
  # @type var dtd_keys: Array[String]
  dtd_keys = dtd.keys
  # @type var element_decls: Hash[String, Nokogiri::XML::ElementDecl]?
  element_decls = dtd.elements
  # @type var entity_decls: Hash[String, Nokogiri::XML::EntityDecl]?
  entity_decls = dtd.entities
  maybe_string = dtd.external_id
  maybe_string = dtd.system_id
  # @type var html_dtd: bool
  html_dtd = dtd.html_dtd?
  errors = dtd.validate(doc)

  attribute_decls.each_value do |decl|
    # @type var integer: Integer
    integer = decl.attribute_type
    maybe_string = decl.default
    # @type var strings: Array[String]
    strings = decl.enumeration
  end

  element_decls&.each_value do |decl|
    # @type var integer: Integer
    integer = decl.element_type
    # @type var content: Nokogiri::XML::ElementContent?
    content = decl.content
    if content
      maybe_string = content.name
      integer = content.type
      integer = content.occur
      # @type var children: Array[Nokogiri::XML::ElementContent]
      children = content.children
      doc = content.document
    end
  end

  entity_decls&.each_value do |decl|
    maybe_string = decl.content
    maybe_string = decl.original_content
    # @type var integer: Integer
    integer = decl.entity_type
  end
end

# @type var reference: Nokogiri::XML::EntityReference
reference = Nokogiri::XML::EntityReference.new(doc, "greeting")
node_set = reference.children

# Builder
# @type var builder: Nokogiri::XML::Builder
builder = Nokogiri::XML::Builder.new(encoding: "UTF-8") do |xml|
  # @type var typed_builder: Nokogiri::XML::Builder
  typed_builder = xml
  typed_builder.text "hello"
  typed_builder.cdata "<raw>"
  typed_builder.comment "note"
end
builder = Nokogiri::XML::Builder.with(doc.root || doc.create_element("root"))
builder = Nokogiri::XML::Builder.new
builder = builder["noko"]
string = builder.to_xml
doc = builder.doc
node = builder.parent
# @type var node_builder: Nokogiri::XML::Builder::NodeBuilder
node_builder = builder.text("hello")
node_set = builder << "<extra/>"
