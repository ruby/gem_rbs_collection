require "http/accept"
require "http/accept/charsets"
require "strscan"

# @type var media_types: Array[HTTP::Accept::MediaTypes::MediaRange]
media_types = HTTP::Accept::MediaTypes.parse("text/html;q=0.5, application/json; version=1")
media_types = HTTP::Accept::MediaTypes.parse("text/plain; a=\"b\r\n c\"", false)
media_types = HTTP::Accept::MediaTypes.browser_preferred_media_types({ "HTTP_ACCEPT" => "text/html" })

range = media_types.first or raise
# @type var mime_type: String
mime_type = range.mime_type
# @type var type: String
type = range.type
# @type var subtype: String
subtype = range.subtype
range.parameters["charset"]
# @type var quality_factor: Float
quality_factor = range.quality_factor
# @type var string: String
string = range.to_s
string = range.to_str
string = range.parameters_string
# @type var parts: [String, String]
parts = range.split("/", 2)
range === "text/html"

# @type var ranges: Enumerator[HTTP::Accept::MediaTypes::MediaRange, nil]
ranges = HTTP::Accept::MediaTypes::MediaRange.parse(StringScanner.new("text/html, */*"))
HTTP::Accept::MediaTypes::MediaRange.parse(StringScanner.new("text/html"), true) do |media_range|
  media_range.mime_type
end

# @type var content_type: HTTP::Accept::ContentType
content_type = HTTP::Accept::ContentType.new("application", "json", charset: "utf-8")
# @type var media_range_new: HTTP::Accept::MediaTypes::MediaRange
media_range_new = HTTP::Accept::MediaTypes::MediaRange.new("text")

map = HTTP::Accept::MediaTypes::Map.new
map << content_type
map << "text/plain"
map["image/png"] = :png
map["image/png"]
# @type var match: [untyped, HTTP::Accept::MediaTypes::MediaRange]?
match = map.for(media_types)
object, media_range = map.for(["text/plain"])
map.freeze

# @type var charsets: Array[HTTP::Accept::Charsets::Charset]
charsets = HTTP::Accept::Charsets.parse("utf-8, iso-8859-1;q=0.5")
charsets = HTTP::Accept::Charsets.browser_preferred_charsets({})
charset = charsets.first or raise
# @type var name: String
name = charset.charset
# @type var q: String?
q = charset.q
quality_factor = charset.quality_factor

# @type var codings: Array[HTTP::Accept::Encodings::ContentCoding]
codings = HTTP::Accept::Encodings.parse("gzip, deflate;q=0.5")
codings = HTTP::Accept::Encodings.browser_preferred_content_codings({ "HTTP_ACCEPT_ENCODING" => "" })
name = codings.first&.encoding || "identity"

# @type var languages: Array[HTTP::Accept::Languages::LanguageRange]
languages = HTTP::Accept::Languages.parse("da, en-gb;q=0.8, en;q=0.7")
name = languages.first&.locale || "en"

# @type var locales: HTTP::Accept::Languages::Locales
locales = HTTP::Accept::Languages::Locales.new(["en-nz", "en-us"])
# @type var desired: Array[String]
desired = locales & languages
locales.include?("en")
string = locales.join(",")
locales = locales + ["ja"]
locales.each { |locale| locale.upcase }

# @type var coding: HTTP::Accept::Encodings::ContentCoding
coding = HTTP::Accept::Encodings::ContentCoding.new("gzip")
# @type var language: HTTP::Accept::Languages::LanguageRange
language = HTTP::Accept::Languages::LanguageRange.new("en", "0.5")

# @type var sorted: Array[HTTP::Accept::Charsets::Charset]
sorted = HTTP::Accept::Sort.by_quality_factor([HTTP::Accept::Charsets::Charset.new("utf-8", "0.5")])

string = HTTP::Accept::QuotedString.quote("a\"b")
string = HTTP::Accept::QuotedString.unquote("\"a\\\"b\"")
string = HTTP::Accept::VERSION
