require "regexp_parser"

regex = /a?(b+(c)d)*(?<name>[0-9]+)/i
Regexp::Parser.parse(regex, 'ruby/2.1') do |token|
  puts token.inspect
end
Regexp::Parser.parse(
  'a+ # Recognizes a and A...',
  options: ::Regexp::EXTENDED | ::Regexp::IGNORECASE
)

# @type var root: Regexp::Expression::Root
root = Regexp::Parser.parse(regex)
# @type var size: Integer
size = Regexp::Parser.parse(regex) { |r| r.length }
# @type var first: Regexp::Expression::Base?
first = root[0]
# @type var source: String
source = root.to_s
# @type var exps: Array[Regexp::Expression::Base]
exps = root.expressions
# @type var reps: Range[Integer | Float]
reps = root[1]&.repetitions || (1..1)
# @type var quantifier: Regexp::Expression::Quantifier?
quantifier = root[1]&.quantifier
# @type var max: Integer?
max = quantifier&.max
# @type var parent: Regexp::Expression::Subexpression?
parent = root[0]&.parent
# @type var hash: Hash[Symbol, untyped]
hash = root.to_h
# @type var refs: Array[Regexp::Expression::Group::Capture | Regexp::Expression::Root]
refs = root.referenced_expressions

root.each_expression do |exp, index|
  puts "#{index}: #{exp.type} #{exp.token} #{exp.text} #{exp.ts} #{exp.human_name}"
end
# @type var walked: Regexp::Expression::Root
walked = root.traverse { |event, exp, _index| puts "#{event} #{exp.class}" }
# @type var names: Array[String]
names = root.flat_map(true) { |exp, _index| exp.class.name.to_s }
# @type var pairs: Array[[Regexp::Expression::Base, Integer]]
pairs = root.flat_map

# @type var length: Regexp::MatchLength
length = Regexp::MatchLength.of(/a{2,4}/)
# @type var lengths: Array[Integer]
lengths = length.to_a
# @type var upper: Integer | Float
upper = length.max

# @type var tokens: Array[Regexp::Token]
tokens = Regexp::Lexer.lex(/a(b)/)
# @type var texts: Array[String]
texts = Regexp::Lexer.lex('a(b)') { |token| token.text }
# @type var nothing: nil
nothing = Regexp::Lexer.lex('a', collect_tokens: false)
# @type var level: Integer
level = tokens.first&.level || 0

# @type var scanned: Array[[Symbol, Symbol, String, Integer, Integer]]
scanned = Regexp::Scanner.scan(/a+/) { |type, token, text, ts, te| puts "#{type} #{token} #{text} #{ts} #{te}" }

# @type var syntax: singleton(Regexp::Syntax::Base)
syntax = Regexp::Syntax.for('ruby/3.2')
# @type var implemented: bool
implemented = syntax.implements?(:literal, :literal)
# @type var supported: bool?
supported = Regexp::Syntax.supported?('ruby/3.2')

# @type var literal: Regexp::Expression::Literal
literal = Regexp::Expression::Literal.construct(text: 'a')
# @type var start: Integer?
start = literal.ts
# @type var quantified: Regexp::Expression::Quantifier
quantified = literal.quantify(Regexp::Token.new(:quantifier, :zero_or_more, '*'))
# @type var match: MatchData?
match = literal.match('a')
# @type var capture_level: Integer?
capture_level = Regexp::Parser.parse('(a)').each_expression.find { |exp, _| exp.capturing? }&.first&.level
# @type var enum: Enumerator[[Regexp::Expression::Base, Integer], nil]
enum = root.each_expression(true)

begin
  Regexp::Parser.parse('(')
rescue Regexp::Parser::Error => e
  puts e.message
end
