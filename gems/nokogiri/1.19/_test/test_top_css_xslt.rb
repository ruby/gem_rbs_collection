require "nokogiri"

# @type var xml_doc: Nokogiri::XML::Document
xml_doc = Nokogiri.XML("<root><a>x</a></root>", url: "http://example.com/", encoding: "UTF-8") { |config| config.strict }
xml_doc = Nokogiri::XML("<root/>", nil, "UTF-8", Nokogiri::XML::ParseOptions::DEFAULT_XML)

# @type var html_doc: Nokogiri::HTML4::Document
html_doc = Nokogiri.HTML4("<p>x</p>")
html_doc = Nokogiri::HTML("<p>x</p>", nil, nil, Nokogiri::XML::ParseOptions::DEFAULT_HTML)

# @type var html5_doc: Nokogiri::HTML5::Document
html5_doc = Nokogiri.HTML5("<p>x</p>", max_errors: 10) { |options| options[:max_tree_depth] = 100 }

# @type var parsed: Nokogiri::XML::Document
parsed = Nokogiri.parse("<root/>") { |doc| doc.root }

# @type var slop: Nokogiri::XML::Document & Nokogiri::Decorators::Slop
slop = Nokogiri::Slop("<html><body><p>x</p></body></html>")

# @type var root: Nokogiri::XML::Node?
root = Nokogiri { |builder| builder.comment("x") }
root = Nokogiri.make("<b>x</b>")
root = Nokogiri.make { |builder| builder.comment("x") }

# @type var patches: Array[String]
patches = Nokogiri.libxml2_patches

# @type var flag: boolish
flag = Nokogiri.uses_libxml?(">= 2.9")
flag = Nokogiri.uses_gumbo?

# @type var version: String
version = Nokogiri::VERSION
version = Nokogiri::LIBXML_COMPILED_VERSION

# @type var gem_version: Gem::Version
gem_version = Nokogiri::VersionInfo.instance.loaded_libxml_version

# @type var warnings: Array[String]
warnings = Nokogiri::VersionInfo.instance.warnings

# @type var xpaths: Array[String]
xpaths = Nokogiri::CSS.xpath_for("div > p, a")
xpaths = Nokogiri::CSS.xpath_for("p", prefix: ".//", ns: { "x" => "http://example.com/" }, cache: false)
visitor = Nokogiri::CSS::XPathVisitor.new(builtins: Nokogiri::CSS::XPathVisitor::BuiltinsConfig::OPTIMAL, doctype: Nokogiri::CSS::XPathVisitor::DoctypeConfig::HTML5)
xpaths = Nokogiri::CSS.xpath_for("p", visitor: visitor)

# @type var config: Hash[Symbol, untyped]
config = visitor.config

# @type var prefix: String
prefix = visitor.prefix

# @type var handler: Nokogiri::EncodingHandler?
handler = Nokogiri::EncodingHandler["UTF-8"]
puts handler.name if handler

# @type var alias_name: String
alias_name = Nokogiri::EncodingHandler.alias("UTF-8", "MY-UTF-8")

# @type var deleted: true?
deleted = Nokogiri::EncodingHandler.delete("MY-UTF-8")

xsl = <<~XSL
  <xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:param name="title"/>
    <xsl:template match="/"><out><xsl:value-of select="$title"/></out></xsl:template>
  </xsl:stylesheet>
XSL

# @type var stylesheet: Nokogiri::XSLT::Stylesheet
stylesheet = Nokogiri::XSLT(xsl)
stylesheet = Nokogiri::XSLT.parse(xsl, { "http://example.com/functions" => Class.new })

# @type var params: Array[String]
params = Nokogiri::XSLT.quote_params({ "title" => "Aaron's List" })

# @type var result: Nokogiri::XML::Document
result = stylesheet.transform(xml_doc, params)
result = stylesheet.transform(xml_doc, { "title" => "'x'" })

# @type var output: String
output = stylesheet.apply_to(xml_doc)
output = stylesheet.serialize(result)
