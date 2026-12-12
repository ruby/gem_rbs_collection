require "commonmarker"

# @type var version: String
version = Commonmarker::VERSION
_ = Commonmarker::Config::OPTIONS
_ = Commonmarker::Config::PLUGINS

# @type var html: String
html = Commonmarker.to_html('"Hi *there*"', options: { parse: { smart: true } })

converter = Commonmarker.new(
  options: { parse: { smart: true }, extension: { header_attributes: true, alerts: true } },
  plugins: { syntax_highlighter: nil }
)
# @type var doc: Commonmarker::Node
doc = converter.parse("## Intro {#intro .big data-x=1}\n\nHello\n")
# @type var html2: String
html2 = converter.to_html(doc)
# @type var html3: String
html3 = converter.to_html("*Hello*")
# @type var md: String
md = converter.to_commonmark(doc)
# @type var md2: String
md2 = converter.to_commonmark("*Hello*")

# @type var doc2: Commonmarker::Node
doc2 = Commonmarker.parse("*Hello* world", options: { parse: { smart: true } })
# @type var node_html: String
node_html = doc2.to_html(options: { render: { hardbreaks: true } })
# @type var node_md: String
node_md = doc2.to_commonmark

# @type var pos: Commonmarker::Node::source_position
pos = doc.source_position
# @type var node_type: Symbol
node_type = doc.type
_ = doc.inspect

if (heading = doc.first_child)
  # @type var attrs: Commonmarker::Node::node_attributes?
  attrs = heading.attributes
  heading.attributes = { classes: ["lede"], pairs: { "data-x" => "2" } }
  heading.attributes = nil
  # @type var lvl: Integer
  lvl = heading.header_level
  heading.header_level = 3
end

doc.walk do |node|
  _ = node.parent
  _ = node.next_sibling
  _ = node.previous_sibling
end
# @type var walk_enum: Enumerator[Commonmarker::Node, void]
walk_enum = doc.walk
# @type var each_enum: Enumerator[Commonmarker::Node, void]
each_enum = doc.each

para = Commonmarker::Node.new(:paragraph)
text = Commonmarker::Node.new(:text, content: "hi")
text.string_content = "updated"
para.append_child(text)
doc.prepend_child(para)
para.insert_after(Commonmarker::Node.new(:paragraph))
para.insert_before(Commonmarker::Node.new(:paragraph))
para.replace(Commonmarker::Node.new(:paragraph))
if (last = doc.last_child)
  # @type var deleted: Commonmarker::Node
  deleted = last.delete
end

cb = Commonmarker::Node.new(:code_block, fenced: true)
cb.fenced = false
_ = cb.fenced?
cb.fence_info = "ruby"
cb.literal = "puts 1"

list = Commonmarker::Node.new(:list, type: :bullet)
list.list_type = :ordered
list.list_start = 2
list.list_tight = true

link = Commonmarker::Node.new(:link, url: "https://example.com", title: "Example")
link.url = "https://example.org"
link.title = "Org"
