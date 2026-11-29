require "cfpropertylist"

data = {
  "name" => "John Doe",
  "missing" => true,
  "last_seen" => Time.now,
  "friends" => ["Jane Doe", "Julian Doe"],
  "likes" => { "me" => false },
  "count" => 1,
  "ratio" => 1.5,
  "blob" => CFPropertyList::Blob.new("\x00\x01")
}

# @type var cftypes: CFPropertyList::CFType
cftypes = CFPropertyList.guess(data)
CFPropertyList.guess(:symbol, convert_unknown_to_string: true)

plist = CFPropertyList::List.new
plist.value = cftypes
plist.formatted = true

# @type var binary: String
binary = plist.to_str(CFPropertyList::List::FORMAT_BINARY)
# @type var xml: String
xml = plist.to_str(CFPropertyList::List::FORMAT_XML, formatted: false)
plist.to_str(CFPropertyList::List::FORMAT_PLAIN)

path = "example.plist"
# @type var written: Integer
written = plist.save(path, CFPropertyList::List::FORMAT_BINARY)
written.succ

# @type var loaded: CFPropertyList::List
loaded = CFPropertyList::List.new(file: path)
loaded.format.succ
# @type var filename: (String | _ToPath)?
filename = loaded.filename
loaded.filename = filename
CFPropertyList.native_types(loaded.value)
CFPropertyList.native_types(loaded.value, true)

loaded.load(path)
loaded.load_binary(path)
# @type var reloaded: CFPropertyList::CFType?
reloaded = loaded.load_str(binary, CFPropertyList::List::FORMAT_BINARY)
reloaded&.value
loaded.load_binary_str(binary)
loaded.load_xml_str(xml)

from_data = CFPropertyList::List.new(data: xml, format: CFPropertyList::List::FORMAT_XML)
case (value = from_data.value)
when CFPropertyList::CFDictionary
  value.value.each_value do |entry|
    entry.to_plain(nil)
  end
end

string = CFPropertyList::CFString.new("text")
# @type var text: String?
text = string.value
text&.upcase
# @type var plain: String
plain = string.to_plain(nil)
plain.upcase

integer = CFPropertyList::CFInteger.new(42)
# @type var number: Integer
number = integer.value
number.succ

real = CFPropertyList::CFReal.new(1.5)
real.value.abs

boolean = CFPropertyList::CFBoolean.new(true)
boolean.value & false

date = CFPropertyList::CFDate.new(Time.now)
# @type var time: Time
time = date.value
time.year
# @type var timestamp: Integer
timestamp = date.get_value
timestamp.succ
date.get_value(CFPropertyList::CFDate::TIMESTAMP_APPLE)
CFPropertyList::CFDate.new(0.0, CFPropertyList::CFDate::TIMESTAMP_APPLE).value.year
CFPropertyList::CFDate.date_string(Time.now).upcase

blob = CFPropertyList::CFData.new("raw bytes", CFPropertyList::CFData::DATA_RAW)
# @type var encoded: String
encoded = blob.encoded_value
encoded.upcase
# @type var decoded: String
decoded = blob.decoded_value
decoded.bytesize

array = CFPropertyList::CFArray.new([string, integer])
# @type var elements: Array[CFPropertyList::CFType]
elements = array.value
elements.size
dictionary = CFPropertyList::CFDictionary.new({ "key" => array })
# @type var entries: Hash[untyped, CFPropertyList::CFType]
entries = dictionary.value
entries["key"]
CFPropertyList::CFUid.new(1).value.succ

# @type var array_plist: String
array_plist = [1, "two"].to_plist
array_plist.bytesize
{ "key" => "value" }.to_plist(plist_format: CFPropertyList::List::FORMAT_XML).upcase
[1, 2].each.to_plist.bytesize

begin
  CFPropertyList.guess(Object.new)
rescue CFTypeError => e
  e.message
rescue CFFormatError, CFPlistError
  nil
end
