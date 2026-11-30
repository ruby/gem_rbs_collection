require "nokogiri"
require "stringio"

doc = Nokogiri::XML(<<~XML)
  <root xmlns:f="http://example.com/f">
    <item id="a" class="x y">one</item>
    <item id="b">two</item>
    <f:item/>
  </root>
XML

root = doc.root
raise unless root

# Node creation and copying
# @type var node: Nokogiri::XML::Node
node = Nokogiri::XML::Node.new("child", doc)
node = Nokogiri::XML::Node.new("child", doc) { |n| n["k"] = "v" }
# @type var element: Nokogiri::XML::Element
element = Nokogiri::XML::Element.new("e", doc)
element = element.dup
element = element.clone(0, doc)

# Attributes
# @type var value: String?
value = root.at_css("item")&.[]("id")
value = node[:k]
value = node.set_attribute("k", 1)
# @type var attr: Nokogiri::XML::Attr?
attr = node.attribute("k")
attr = node.attribute_with_ns("k", nil)
attr = node.remove_attribute("missing")
# @type var attrs: Array[Nokogiri::XML::Attr]
attrs = node.attribute_nodes
# @type var strings: Array[String]
strings = node.keys
strings = node.values
strings = node.classes
strings = node.kwattr_values("class")
# @type var bool: bool
bool = node.key?("k")
bool = node.value?("v")
bool = node.namespaced_key?("k", nil)
node.each { |name, val| puts name + val }
node = node.add_class("a").append_class(%w[b c]).remove_class("a").remove_class
node = node.kwattr_add("rel", "x").kwattr_append("rel", ["y"]).kwattr_remove("rel", nil)

# Tree navigation
# @type var maybe_node: Nokogiri::XML::Node?
maybe_node = root.child
maybe_node = root.parent
maybe_node = root.next_sibling
maybe_node = root.previous_sibling
# @type var maybe_element: Nokogiri::XML::Element?
maybe_element = root.first_element_child
maybe_element = root.last_element_child
maybe_element = root.next_element
maybe_element = root.previous_element
# @type var node_set: Nokogiri::XML::NodeSet
node_set = root.children
node_set = root.element_children
node_set = root.ancestors
node_set = root.ancestors("root")
node_set = root > "item"
# @type var document: Nokogiri::XML::Document
document = root.document

# Searching
maybe_node = root.at("item")
maybe_node = root.at_css("item")
maybe_node = root.at_xpath(".//item")
node_set = root.css("item")
node_set = root.xpath(".//item")
node_set = root.search("item", ".//item")

# Manipulating the tree
node = root << "<new/>"
node = root << node
node_set = root.add_child("<a/><b/>")
element = root.add_child(element)
node_set = root.prepend_child(doc.fragment("<c/>"))
element = node_set.first&.add_next_sibling(Nokogiri::XML::Element.new("sib", doc)) || element
node = node.before("<d/>").after(Nokogiri::XML::Node.new("e", doc))
node = node.wrap("<wrapper/>")
node_set = node.replace("<replaced/>")
# @type var markup: Nokogiri::XML::Node | String
markup = rand > 0.5 ? node : "<m/>"
# @type var added: Nokogiri::XML::Node | Nokogiri::XML::NodeSet
added = root.add_child(markup)
root.children = "<x/>"
root.inner_html = "<y/>"
# @type var parsed: Nokogiri::XML::NodeSet
parsed = root.parse("<z/>") { |options| options.recover }
node = root.do_xinclude(Nokogiri::XML::ParseOptions::DEFAULT_XML, safe_copy: true)

# Content and serialization
# @type var string: String
string = root.content
root.content = "text"
string = root.to_s
string = root.to_html
string = root.to_xml(indent: 2)
string = root.to_xhtml(encoding: "UTF-8")
string = root.inner_html
string = root.serialize(encoding: "UTF-8", save_with: Nokogiri::XML::Node::SaveOptions::DEFAULT_XML)
string = root.serialize("UTF-8") { |config| config.format.as_xml }
string = root.path
string = root.css_path
string = root.canonicalize
# @type var io: StringIO
io = root.write_to(StringIO.new, encoding: "UTF-8")
io = root.write_xml_to(StringIO.new)
# @type var maybe_lang: String?
maybe_lang = root.lang
# @type var integer: Integer
integer = root.line
integer = root.node_type
# @type var maybe_integer: Integer?
maybe_integer = root <=> node

# Predicates
bool = root.element?
bool = root.text?
bool = root.blank?
bool = root.matches?("root")
bool = root == node

# Namespaces
# @type var namespaces: Hash[String, String]
namespaces = root.namespaces
# @type var namespace_list: Array[Nokogiri::XML::Namespace]
namespace_list = root.namespace_definitions
# @type var namespace: Nokogiri::XML::Namespace
namespace = root.add_namespace_definition("g", "http://example.com/g")
# @type var maybe_namespace: Nokogiri::XML::Namespace?
maybe_namespace = root.namespace

# Pattern matching
# @type var keys: Hash[Symbol, untyped]
keys = root.deconstruct_keys([:name, :attributes])

# Save options
# @type var save_options: Nokogiri::XML::Node::SaveOptions
save_options = Nokogiri::XML::Node::SaveOptions.new(Nokogiri::XML::Node::SaveOptions::FORMAT).as_xml.no_declaration
bool = save_options.format?
integer = save_options.to_i

# NodeSet
items = root.css("item")
maybe_node = items.first
# @type var node_list: Array[Nokogiri::XML::Node]
node_list = items.first(2)
node_list = items.to_a
maybe_node = items.last
maybe_node = items[0]
# @type var maybe_set: Nokogiri::XML::NodeSet?
maybe_set = items[0, 2]
maybe_set = items[0..1]
integer = items.length
bool = items.empty?
bool = items.include?(node)
maybe_integer = items.index(node)
string = items.text
string = items.inner_html
string = items.to_html
node_set = items | root.children
node_set = items & root.children
node_set = items - root.children
node_set = items.add_class("z").remove_attr("id")
attr = items.attr("id")
node_set = items.attr("data-x", "1")
node_set = items.attr("data-y") { |n| n.name }
node_list = items.deconstruct
node_set = Nokogiri::XML::NodeSet.new(doc, [node]) { |set| set.push(node) }
items.each { |item| puts item.name }
# @type var enumerator: Enumerator[Nokogiri::XML::Node, Nokogiri::XML::NodeSet]
enumerator = items.each

# Notation
# @type var new_notation: Nokogiri::XML::Notation
new_notation = Nokogiri::XML::Notation.new("n", nil, "sys")
doc.internal_subset&.notations&.each_value do |notation|
  # @type var notation_name: String
  notation_name = notation.name
  # @type var system_id: String?
  system_id = notation.system_id
end
