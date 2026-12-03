require "mail"

# Building a message: the block runs with the message as self, or gets it as an argument
# @type var message: Mail::Message
message = Mail::Message.new do
  to "you@example.com"
  from "me@example.com"
  subject "Hello"
  body "Hi there"
end
Mail::Message.new { |m| m.subject = "Hi" }
Mail::Message.new("Subject: hi\r\n\r\nbody")
Mail::Message.new(to: "you@example.com", body: "hi")

# Header accessors: no argument reads the field, an argument sets it and returns it
# @type var to: Mail::AddressContainer[String?] | String | nil
to = message.to
# @type var set_to: String
set_to = message.to("other@example.com")
# @type var subject: String?
subject = message.subject
# @type var date: DateTime | String | nil
date = message.date
message.date(Time.now)
# @type var message_id: String?
message_id = message.message_id
# @type var references: String | Array[String] | nil
references = message.references
# @type var keywords: Array[String] | String | nil
keywords = message.keywords
# @type var received: Mail::Field | Array[Mail::Field] | nil
received = message.received
# @type var content_type: String?
content_type = message.content_type
# @type var envelope_from: String?
envelope_from = message.smtp_envelope_from
# @type var envelope_to: Array[String?]
envelope_to = message.smtp_envelope_to
# @type var addrs: Array[String?]
addrs = message.destinations + message.from_addrs + message.to_addrs + message.cc_addrs + message.bcc_addrs
# @type var field: Mail::Field | Array[Mail::Field] | nil
field = message[:to]
# @type var header: Mail::Header
header = message.header
# @type var transport: singleton(Mail::Encodings::TransferEncoding)?
transport = message.transport_encoding

# Body and parts
# @type var body: Mail::Body
body = message.body
# @type var body_encoding: String
body_encoding = message.body_encoding
# @type var text: Mail::Part
text = message.text_part do
  body "plain text"
end
message.html_part { |part| part.body = "<p>html</p>" }
# @type var html: Mail::Message?
html = message.html_part
message.part(content_type: "text/plain") { |part| part.body = "more" }
message.add_part(Mail::Part.new(body: "extra"))
# @type var parts: Mail::PartsList[Mail::Message]
parts = message.parts
# @type var first_part: Mail::Message?
first_part = parts.first
parts.each { |part| part.content_type }
# @type var part_count: Integer
part_count = parts.size + parts.recursive_size
part_count = parts.index(message) || parts.count(message)
# @type var part_bodies: Mail::PartsList[String]
part_bodies = parts.map { |part| part.body.to_s }
# @type var part_array: Array[Mail::Message]
part_array = parts.flat_map { |part| [part] }
part_array = parts.reverse + parts.select(&:multipart?)
part_array = parts << Mail::Part.new
part_array = parts.to_a
# @type var attachments: Mail::AttachmentsList
attachments = message.attachments
message.add_file(filename: "a.txt", content: "data")
# @type var multipart: bool
multipart = message.multipart?
# @type var all_parts: Array[Mail::Message]
all_parts = message.all_parts

# Output
# @type var encoded: String
encoded = message.encoded
# @type var mime_type: String?
mime_type = message.mime_type
# @type var charset: String?
charset = message.charset
# @type var reply: Mail::Message
reply = message.reply { subject "Re: Hello" }
# @type var order: Integer?
order = message <=> reply
# @type var same: bool
same = message == reply
# @type var yaml: String
yaml = message.to_yaml
# @type var loaded: Mail::Message
loaded = Mail::Message.from_yaml(yaml)
message.without_attachments!

# Part
part = Mail::Part.new { content_type "image/png" }
# @type var cid: String
cid = part.cid
# @type var url: String
url = part.url
# @type var inline: bool?
inline = part.inline?
# @type var action: String | Array[String] | nil
action = part.action

# SmtpEnvelope
envelope = Mail::SmtpEnvelope.new(Mail.new(from: "me@example.com", to: "you@example.com", body: "hi"))
# @type var smtp_from: String
smtp_from = envelope.from
# @type var smtp_to: Array[String]
smtp_to = envelope.to
