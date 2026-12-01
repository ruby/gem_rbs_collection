require "mail"

# Mail module functions
# @type var message: Mail::Message
message = Mail.new do
  to "you@example.com"
  from "me@example.com"
  subject "Hello"
  body "Hi there"
end

# @type var message2: Mail::Message
message2 = Mail.new(to: "you@example.com") { |m| m.subject "Hi" }

# @type var delivery: untyped
delivery = Mail.defaults do
  delivery_method :test
end

# @type var delivered: Mail::Message
delivered = Mail.deliver do
  to "you@example.com"
  from "me@example.com"
end

Mail.all { |mail| mail }
# @type var observers: Array[untyped]?
observers = Mail.register_observer(Object.new)
# @type var informed: Array[untyped]
informed = Mail.inform_observers(message)
# @type var tag: String
tag = Mail.random_tag

# Body
# @type var body: Mail::Body
body = Mail::Body.new(["line one\n", "line two\n"])
# @type var decoded: String
decoded = body.decoded
# @type var encoded: String
encoded = body.encoded("base64")
# @type var position: Integer?
position = body =~ /line/
# @type var match: MatchData?
match = body.match("line")
# @type var encoding: String
encoding = body.encoding
# @type var preamble: String?
preamble = body.preamble
# @type var multipart: Mail::Body
multipart = Mail::Body.new("--abc\r\nContent-Type: text/plain\r\n\r\nOne\r\n--abc--\r\n").split!("abc")
# @type var best: singleton(Mail::Encodings::TransferEncoding)?
best = body.negotiate_best_encoding("7bit")

# Header
# @type var header: Mail::Header
header = Mail::Header.new("To: you@example.com\r\nX-Spam: 1\r\nX-Spam: 2\r\n")
# @type var field: Mail::Field | Array[Mail::Field] | nil
field = header["To"]
# @type var field_list: Mail::FieldList
field_list = header.fields
# @type var names: Array[String]
names = header.map { |f| f.name }
# @type var has_date: bool
has_date = header.has_date?
# @type var header_string: String
header_string = header.encoded

# AttachmentsList
# @type var attachments: Mail::AttachmentsList
attachments = Mail::AttachmentsList.new([])
attachments["note.txt"] = "Hello"
# @type var attachment: Mail::Part
attachment = attachments[0]
# @type var by_name: Mail::Part?
by_name = attachments["note.txt"]

# IndifferentHash
# @type var hash: Mail::IndifferentHash
hash = Mail::IndifferentHash.new(a: 1).merge(b: 2)
# @type var key: bool
key = hash.key?(:a)

# Utilities
# @type var quoted: String
quoted = Mail::Utilities.quote_phrase("John Q. Public")
# @type var lines: Array[String]
lines = Mail::Utilities.map_lines("a\nb") { |line| line.chomp }
# @type var indexed: Array[String]
indexed = Mail::Utilities.map_with_index(%w[a b]) { |word, index| "#{index}#{word}" }
# @type var blank: bool
blank = Mail::Utilities.blank?(" ")
# @type var b_value: [String, String]
b_value = Mail::Utilities.b_value_encode("hello")
# @type var version: String
version = Mail::VERSION.version

# Matchers
# @type var matcher: Mail::Matchers::HasSentEmailMatcher
matcher = Mail::Matchers::HasSentEmailMatcher.new(nil).to("you@example.com").with_subject("Hello")
# @type var any: bool
any = Mail::Matchers::AnyAttachmentMatcher.new === message
