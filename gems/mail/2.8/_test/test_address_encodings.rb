require "mail"

address = Mail::Address.new('Mikel Lindsaar (My email address) <mikel@test.lindsaar.net>')
# @type var string: String
string = address.format
string = address.format(:encode)
string = address.to_s
string = address.encoded
string = address.decoded
string = address.raw
string = address.inspect
# @type var maybe_string: String?
maybe_string = address.address
maybe_string = address.display_name
maybe_string = address.local
maybe_string = address.domain
maybe_string = address.domain(:encode)
maybe_string = address.name
maybe_string = address.group
# @type var comments: Array[String]?
comments = address.comments

empty = Mail::Address.new
empty.address = 'mikel@test.lindsaar.net'
empty.display_name = 'Mikel Lindsaar'
empty.display_name = nil

list = Mail::AddressList.new('ada@test.lindsaar.net, My Group: mikel@test.lindsaar.net, Bob <bob@test.lindsaar.net>;')
# @type var addresses: Array[Mail::Address]
addresses = list.addresses
# @type var group_names: Array[String]
group_names = list.group_names
# @type var grouped: Hash[String, Array[Mail::Address]]
grouped = list.addresses_grouped_by_group

content_type = Mail::ContentTypeElement.new('text/plain; charset=utf-8')
string = content_type.main_type
string = content_type.sub_type
# @type var parameters: Array[Hash[String, String]]
parameters = content_type.parameters
parameters = Mail::ContentDispositionElement.new('attachment; filename=a.txt').parameters
string = Mail::ContentTransferEncodingElement.new('base64').encoding
# @type var message_ids: Array[String]
message_ids = Mail::MessageIdsElement.new('<a@b> <c@d>').message_ids
maybe_string = Mail::MessageIdsElement.parse(nil).message_id
received = Mail::ReceivedElement.new('from x by y; Mon, 1 Jan 2001 00:00:00 +0000')
maybe_string = received.info
string = received.to_s

# @type var defined: bool
defined = Mail::Encodings.defined?(:base64)
string = Mail::Encodings.get_name(:base64)
string = Mail::Encodings.transcode_charset('abc', Encoding::ISO_8859_1, Encoding::UTF_8)
string = Mail::Encodings.transcode_charset('abc', nil)
string = Mail::Encodings.param_encode('This is fun')
string = Mail::Encodings.param_decode('This%20is%20fun', 'us-ascii')
string = Mail::Encodings.decode_encode('=?UTF-8?B?YQ==?=', :decode)
string = Mail::Encodings.value_decode('=?UTF-8?B?YQ==?=')
string = Mail::Encodings.b_value_encode('This is a string', 'UTF-8')
string = Mail::Encodings.q_value_encode('This is a string', 'UTF-8')
maybe_string = Mail::Encodings.address_encode(['a@b.c', nil])
# @type var chunk_sizes: Array[Integer]
chunk_sizes = Mail::Encodings.each_base64_chunk_byterange('abcdefgh', 4).map(&:bytesize)
# @type var last: Integer
last = Mail::Encodings.each_chunk_byterange('abcdefgh', 3) { |chunk| chunk.bytesize }

string = Mail::Encodings::Base64.encode('abc')
string = Mail::Encodings::QuotedPrintable.decode('a=3Db')
string = Mail::Encodings::SevenBit.encode("a\nb")
# @type var cost: Float
cost = Mail::Encodings::QuotedPrintable.cost('abc')
defined = Mail::Encodings::EightBit.compatible_input?('abc')
# @type var maybe_bool: bool?
maybe_bool = Mail::Encodings::SevenBit.can_transport?(Mail::Encodings::Base64)
string = Mail::Encodings::Base64.to_s

# @type var address_list_struct: Mail::Parsers::AddressListsParser::AddressListStruct
address_list_struct = Mail::Parsers::AddressListsParser.parse('a@b.c')
maybe_string = address_list_struct.addresses.first&.domain
# @type var address_struct: Mail::Parsers::AddressListsParser::AddressStruct
address_struct = Mail::Parsers::AddressListsParser::AddressStruct.new(nil, nil, nil, nil, nil, nil, 'GROUP', nil)
address_struct = Mail::Parsers::AddressListsParser::AddressStruct.new(raw: 'a@b.c', group: 'GROUP')
address_struct = Mail::Parsers::AddressListsParser::AddressStruct['a@b.c', nil, [], 'a']
comments = address_struct.comments
