# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "csv"

csv = CSV.new("header1,header2\nrow1_1,row1_2")
csv.headers

csv = CSV.new("header1,header2\nrow1_1,row1_2", headers: true)
csv.headers
csv.read
csv.headers

[1, 2, 3].to_csv
[1, 2, 3].to_csv(col_sep: '\t')

CSV.open("example.csv") { |csv| csv.read }
csv = CSV.open("example.csv")
csv.read
CSV.open("example.csv", invalid: :replace, undef: :replace, headers: :first_row) do |csv|
  csv.read
  csv.headers
end

CSV.open("example.csv", "w") { |csv| csv << ["a", "b", "c"] }
csv = CSV.open("example.csv", "w")
csv << ["a", "b", "c"]

"1,2,3".parse_csv
"1,2,3".parse_csv(col_sep: '\t')

# Row type depends on `headers:` option
csv = CSV.new("a,b\n1,2", headers: true)
# @type var row: CSV::Row?
row = csv.shift
# @type var table: CSV::Table[CSV::Row]
table = csv.read
csv.each { |r| r.fields }

csv = CSV.new("a,b\n1,2", headers: false)
# @type var array_row: Array[String?]?
array_row = csv.gets
# @type var array_rows: Array[Array[String?]]
array_rows = csv.readlines
csv.each { |r| r.join }

# `CSV.open` returns the block value
# @type var size: Integer
size = CSV.open("example.csv", headers: true) { |csv| csv.shift&.field_row? ? 1 : 0 }
size = CSV.open("example.csv", headers: false) { |csv| csv.shift&.size || 0 }
# @type var with_headers: CSV::with_headers
with_headers = CSV.open("example.csv", headers: :first_row)

# @type var table: CSV::Table[CSV::Row]
table = CSV.parse("a,b\n1,2", headers: true)
CSV.parse("a,b\n1,2", headers: true) { |r| r.fields }
# @type var array_rows: Array[Array[String?]]
array_rows = CSV.parse("a,b\n1,2")
CSV.parse("a,b\n1,2") { |r| r.join }

# @type var table: CSV::Table[CSV::Row]
table = CSV.read("example.csv", headers: true)
# @type var array_rows: Array[Array[String?]]
array_rows = CSV.read("example.csv")

CSV.foreach("example.csv", headers: "a,b") { |r| r.fields }
CSV.foreach("example.csv") { |r| r.join }

# Bare `CSV` accepts any mode
# @type var take_any_csv: ^(CSV) -> void
take_any_csv = ->(csv) { csv.shift }
take_any_csv.(CSV.new("a,b", headers: true))
take_any_csv.(CSV.new("a,b", headers: false))
take_any_csv.(CSV.new("a,b"))

# @type var take_csv_with_headers: ^(CSV::with_headers) -> CSV::Row?
take_csv_with_headers = ->(csv) { csv.shift }
take_csv_with_headers.(CSV.new("a,b", headers: true))

# @type var line_row: CSV::Row?
line_row = CSV.parse_line("a,b\n1,2", headers: true)
# @type var line_array: Array[String?]?
line_array = CSV.parse_line("a,b", col_sep: ",")

# @type var instance_with_headers: CSV::with_headers
instance_with_headers = CSV.instance("a,b\n1,2", headers: true)
# @type var instance_row: CSV::Row?
instance_row = CSV.instance("a,b\n1,2", headers: true) { |csv| csv.shift }
CSV.instance { |csv| csv << ["a", "b"] }

# @type var parsed_row: CSV::Row?
parsed_row = "a,b\n1,2".parse_csv(headers: true)
# @type var parsed_array: Array[String?]?
parsed_array = "a,b".parse_csv(col_sep: ",")

# @type var table: CSV::Table[CSV::Row]
table = CSV.readlines("example.csv", headers: true)
table = CSV.table("example.csv")
table = CSV.table("example.csv", header_converters: nil)

# `header_row` is an optional positional argument
header_row = CSV::Row.new(["a"], ["a"], true)
header_row.header_row?

# `MalformedCSVError` takes a message and a line number
malformed_error = CSV::MalformedCSVError.new("Illegal quoting", 3)
malformed_error.line_number + 1
malformed_error.lineno + 1

# `add_row` and `puts` are aliases of `<<`
CSV.open("example.csv", "w") do |writer|
  writer.add_row(["a", "b"])
  writer.puts(["c", "d"])
end

# `generate_line` and `generate_lines` return a String
# @type var line: String
line = CSV.generate_line(["a", "b"], col_sep: ";")
# @type var lines: String
lines = CSV.generate_lines([["a", "b"], ["c", "d"]])

# `filter` reads from the input and writes each row to the output
CSV.filter("a,b\n1,2\n", +"", in_col_sep: ",", out_col_sep: ";") { |row| row }

# `InvalidEncodingError` is a `MalformedCSVError`
invalid_encoding_error = CSV::InvalidEncodingError.new(Encoding::UTF_8, 3)
invalid_encoding_error.encoding.name
invalid_encoding_error.line_number + 1
# @type var malformed: CSV::MalformedCSVError
malformed = invalid_encoding_error

# `CSV::Row` supports pattern matching
pattern_row = CSV::Row.new(["a"], ["1"])
pattern_row.deconstruct.size
pattern_row.deconstruct_keys(nil).size
pattern_row.deconstruct_keys([:a]).size
