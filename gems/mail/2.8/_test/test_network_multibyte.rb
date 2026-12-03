require "mail"

# Multibyte
# @type var chars: Mail::Multibyte::Chars
chars = Mail::Multibyte::Chars.new("Café périferôl")
# @type var wrapped: String
wrapped = chars.wrapped_string
wrapped = chars.to_s
# @type var cmp: Integer
cmp = chars <=> "abc"
# @type var match: Integer?
match = chars =~ /é/
# @type var piece: Mail::Multibyte::Chars?
piece = chars.slice(0)
piece = chars[0, 2]
piece = chars[1..]
piece = chars.slice(/é/)
chars[0] = "c"
chars[1, 1] = 0x00e9
chars = chars.upcase.downcase.capitalize.titleize.reverse
chars = chars.normalize(:c).decompose.compose.tidy_bytes.limit(4)
chars = chars.upcase!.downcase!.slice!(0..2)
# @type var length: Integer
length = chars.g_length
# @type var responds: bool
responds = chars.respond_to?(:size)

# @type var utf8: bool
utf8 = Mail::Multibyte.is_utf8?("abc")
utf8 = Mail::Multibyte.verify("abc")
# @type var pattern: Regexp?
pattern = Mail::Multibyte.valid_character
# @type var converted: String
converted = Mail::Multibyte.to_utf8("abc")

# @type var codepoints: Array[Integer]
codepoints = Mail::Multibyte::Unicode.u_unpack("Café")
# @type var graphemes: Array[Array[Integer]]
graphemes = Mail::Multibyte::Unicode.g_unpack("Café")
# @type var normalized: String
normalized = Mail::Multibyte::Unicode.normalize("Café", :kd)
normalized = Mail::Multibyte::Unicode.g_pack(graphemes)
# @type var form: Symbol
form = Mail::Multibyte::Unicode.default_normalization_form

# Delivery methods
message = Mail.new(from: "me@example.com", to: "you@example.com", body: "hi")
# @type var settings: Hash[Symbol, untyped]
settings = Mail::Sendmail.new(location: "/usr/sbin/sendmail", arguments: ["-i"]).settings
settings = Mail::SMTP.new(address: "smtp.example.com", port: 587).settings
settings = Mail::FileDelivery.new(location: "/tmp/mails").settings
mailer = Mail::TestMailer.new({})
mailer.deliver!(message)
# @type var severity: Integer
severity = Mail::LoggerDelivery.new(severity: :debug).severity

# Retriever methods
Mail::TestRetriever.new({})
# @type var emails: Array[Mail::Message]
emails = Mail::TestRetriever.emails
retriever = Mail::TestRetriever.new({})
# @type var found: Mail::Message | Array[Mail::Message]
found = retriever.find(count: 5, order: :desc)
found = retriever.first
found = retriever.find { |mail| mail.subject }
emails = retriever.all

imap = Mail::IMAP.new(address: "imap.example.com", port: 993, enable_ssl: true)
imap.find(count: 1) { |mail| mail.subject }
# Only a block of exactly 3 or 4 parameters gets the connection, uid and flags.
imap.find(count: 1) do |_mail, connection, uid, flags|
  # @type var net_imap: Net::IMAP
  net_imap = connection
  net_imap.uid_store(uid, "+FLAGS", flags)
end
imap.connection { |connection| connection.select("INBOX") }
