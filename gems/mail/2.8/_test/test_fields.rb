require "mail"

# Mail::Field
# @type var field_or_nil: Mail::Field?
field_or_nil = Mail::Field.parse("To: mikel@test.lindsaar.net")
field_or_nil = Mail::Field.parse("Subject: Hello", nil)

field = Mail::Field.new("To", "Mikel <mikel@test.lindsaar.net>")
other = Mail::Field.new("Subject", "Hello", nil)
# @type var string: String
string = field.name
string = field.value
string = field.to_s
string = field.inspect
# @type var bool: bool
bool = field.same(other)
bool = field == other
bool = field.responsible_for?(:to)
# @type var integer: Integer
integer = field <=> other
integer = field.field_order_id
# @type var common_field: Mail::CommonField
common_field = field.field
# @type var field_class: singleton(Mail::CommonField)?
field_class = Mail::Field.field_class_for("to")

# Mail::FieldList
list = Mail::FieldList.new
# @type var field_list: Mail::FieldList
field_list = list.add_field(field)
field_list = list << other
field_list = list.delete_field("subject")
# @type var found: Mail::Field | Array[Mail::Field] | nil
found = list.get_field("to")
bool = list.has_field?("to")
string = list.summary

# Mail::CommonField and Mail::UnstructuredField
subject = Mail::SubjectField.new("Hello", "utf-8")
string = subject.name
string = subject.encoded
string = subject.to_s
# @type var maybe_string: String?
maybe_string = subject.decoded
# @type var charset: String | Encoding
charset = subject.charset
bool = subject.singular?
bool = Mail::SubjectField.singular?
# @type var subject_field: Mail::SubjectField
subject_field = Mail::SubjectField.parse("Hello")
optional = Mail::OptionalField.new("X-Mailer", "mail")
string = optional.encoded

# Mail::CommonAddressField
to = Mail::ToField.new("Mikel <mikel@test.lindsaar.net>, bob@test.lindsaar.net")
# An address without a domain ("Foo <bar>") gives nil
# @type var maybe_strings: Array[String?]
maybe_strings = to.addresses
# @type var strings: Array[String]
strings = to.formatted
strings = to.group_names
strings = to.decoded_group_addresses
strings = to.encoded_group_addresses
maybe_string = to.address
# @type var names: Array[String?]
names = to.display_names
# @type var addresses: Array[Mail::Address]
addresses = to.addrs
addresses = to.each { |address| address.format }
# @type var groups: Hash[String, Array[Mail::Address]]
groups = to.groups
to << "alice@test.lindsaar.net"
to.addresses << "carol@test.lindsaar.net"
bcc = Mail::BccField.new("bob@test.lindsaar.net")
bcc.include_in_headers = true
string = bcc.encoded
maybe_string = Mail::ReturnPathField.new("<bob@test.lindsaar.net>").default
strings = Mail::SenderField.new("bob@test.lindsaar.net").addresses

# Mail::CommonDateField
date = Mail::DateField.new("Mon, 2 May 2009 16:07:05 +0000")
# @type var date_time: DateTime?
date_time = date.date_time
date_time = date.default

# Mail::CommonMessageIdField
message_id = Mail::MessageIdField.new("<1234@test.lindsaar.net>")
maybe_string = message_id.message_id
names = message_id.message_ids
strings = Mail::ReferencesField.new(["<a@test>", "<b@test>"]).message_ids
# @type var id_or_ids: String | Array[String?]
id_or_ids = Mail::ReferencesField.new(["<a@test>", "<b@test>"]).default
maybe_string = Mail::ContentIdField.new.content_id

# Content fields
content_type = Mail::ContentTypeField.new("text/plain; charset=utf-8")
string = content_type.main_type
string = content_type.sub_type
string = content_type.string
string = content_type.content_type
string = content_type.value
maybe_string = content_type.filename
# @type var params: Mail::ParameterHash
params = content_type.parameters
maybe_string = params["charset"]
string = params.encoded
string = params.decoded
# @type var content_type_field: Mail::ContentTypeField
content_type_field = Mail::ContentTypeField.with_boundary("multipart/mixed")
disposition = Mail::ContentDispositionField.new("attachment; filename=a.txt")
string = disposition.disposition_type
maybe_string = disposition.filename
string = Mail::ContentTransferEncodingField.new("base64").encoding
maybe_string = Mail::ContentLocationField.new("foo").location
mime_version = Mail::MimeVersionField.new
integer = mime_version.major
string = mime_version.version
strings = Mail::KeywordsField.new("a, b").keywords
received = Mail::ReceivedField.new("from x by y; Mon, 2 May 2009 16:07:05 +0000")
maybe_string = received.info
maybe_string = received.formatted_date
date_time = received.date_time

# Mail::Envelope
envelope = Mail::Envelope.new("mikel@test.lindsaar.net Mon May  2 16:07:05 2009")
maybe_string = envelope.from
date_time = envelope.date
date_time = Mail::EnvelopeFromElement.new("mikel@test.lindsaar.net Mon May  2 16:07:05 2009").date_time
date_time = Mail::ReceivedElement.new("from x by y; Mon, 2 May 2009 16:07:05 +0000").date_time
