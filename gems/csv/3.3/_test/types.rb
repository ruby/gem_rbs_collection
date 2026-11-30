# Pin the inferred types. Each `___error___` call is expected to fail with the
# type in the message (see steep_expectations.yml), so falling back to
# `untyped` (which accepts any method) makes the test fail.

require "csv"

# @type var opts: Hash[Symbol, untyped]
opts = { headers: true, col_sep: ";" }

# Instances
CSV.new("a,b", headers: true).___error___
CSV.new("a,b", headers: :first_row).___error___
CSV.new("a,b", headers: false).___error___
CSV.new("a,b").___error___
CSV.new("a,b", **opts).___error___
CSV.new("a,b", headers: [true, false].sample).___error___

# Rows
CSV.new("a,b", headers: true).shift.___error___
CSV.new("a,b", headers: true).read.___error___
CSV.new("a,b", headers: false).shift.___error___
CSV.new("a,b", headers: false).read.___error___

# CSV.open
CSV.open("example.csv", headers: true).___error___
CSV.open("example.csv", headers: false).___error___
CSV.open("example.csv").___error___
CSV.open("example.csv", headers: true) { |csv| csv }.___error___
CSV.open("example.csv") { |csv| csv }.___error___

# Class methods returning rows
CSV.parse("a,b", headers: true).___error___
CSV.parse("a,b").___error___
CSV.read("example.csv", headers: true).___error___
CSV.read("example.csv").___error___
CSV.foreach("example.csv", headers: true).___error___
CSV.foreach("example.csv").___error___

# `converters:`, `nil_value:` and `empty_value:` change field types, so fields are untyped
CSV.new("1,2", headers: false, converters: :numeric).___error___
CSV.new("1,2", headers: false, nil_value: 0).shift.___error___
CSV.new("1,2", headers: false, empty_value: 0).read.___error___
CSV.new("1,2", headers: true, converters: :numeric).___error___
CSV.open("example.csv", headers: false, converters: :numeric).___error___
CSV.open("example.csv", headers: false, converters: :numeric) { |csv| csv }.___error___
CSV.parse("1,2", converters: :numeric).___error___
CSV.parse("1,2", nil_value: 0) { |row| row.___error___ }
CSV.read("example.csv", converters: :numeric).___error___
CSV.foreach("example.csv", empty_value: 0).___error___
CSV.foreach("example.csv", converters: :all) { |row| row.___error___ }

# CSV.parse_line
CSV.parse_line("a,b", headers: true).___error___
CSV.parse_line("a,b", headers: false).___error___
CSV.parse_line("a,b").___error___
CSV.parse_line("a,b", **opts).___error___
CSV.parse_line("1,2", converters: :numeric).___error___

# CSV.instance
CSV.instance("a,b", headers: true).___error___
CSV.instance("a,b", headers: false).___error___
CSV.instance("a,b").___error___
CSV.instance.___error___
CSV.instance("a,b", headers: true) { |csv| csv }.___error___
CSV.instance("a,b", headers: false, converters: :numeric).___error___

# String#parse_csv
"a,b".parse_csv(headers: true).___error___
"a,b".parse_csv.___error___
"1,2".parse_csv(converters: :numeric).___error___

# CSV.readlines
CSV.readlines("example.csv", headers: true).___error___
CSV.readlines("example.csv").___error___

# CSV.table
CSV.table("example.csv").___error___
CSV.table("example.csv", headers: false).___error___
