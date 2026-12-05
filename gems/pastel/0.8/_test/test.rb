require "pastel"

pastel = Pastel.new
pastel_enabled = Pastel.new(enabled: true, eachline: "\n")
pastel_disabled = Pastel.new(enabled: false, eachline: false)

# Basic styling & chaining
_s1 = pastel.red("Unicorns!") #: String
_s2 = pastel.red.on_green.bold("Unicorns!") #: String
_s3 = pastel.red("Unicorns", "are", "running") #: String
_s4 = pastel.red.on_green("Unicorns") { green.on_red("will ", "dominate") { yellow("the world!") } } #: String
_s5 = pastel.bright_cyan.on_bright_black.underline.strikethrough("Styled") #: String

# Detach
detached = pastel.red.bold.detach
_d1 = detached.call("Error!") #: String
_d2 = detached["Error!"] #: String
_d3 = detached.to_proc #: Pastel::Detached
_d4 = detached == detached #: bool
_d5 = detached.eql?(detached) #: bool
_d6 = detached.inspect #: String
_d7 = detached.hash #: Integer

# Delegated Color & ColorParser methods
_dec = pastel_enabled.decorate("Unicorn", :green, :on_blue, :bold) #: String
_undec = pastel_enabled.undecorate(_dec) #: Array[Hash[Symbol, Symbol | String]]
_parsed = pastel_enabled.parse(_dec) #: Array[Hash[Symbol, Symbol | String]]
_stripped_one = pastel_enabled.strip(_dec) #: String
_stripped_many = pastel_enabled.strip(_dec, _s1) #: Array[String]
_colored = pastel_enabled.colored?(_dec) #: bool
_enabled = pastel_disabled.enabled? #: bool?
_valid = pastel.valid?(:red, "blue") #: bool
_styles = pastel.styles #: Hash[Symbol, Integer | Array[Integer]]
_lookup = pastel.lookup(:red, :on_green) #: String
_aliased = pastel.alias_color(:funky, :red, :bold) #: Array[Symbol]
_eq = pastel == pastel_enabled #: bool
_eql = pastel.eql?(pastel_enabled) #: bool
_str = pastel.to_s #: String
_insp = pastel.inspect #: String
_h = pastel.hash #: Integer

# Pastel::Color
color = Pastel::Color.new(enabled: true, eachline: "\n")
_c_clear = color.clear #: String
_c_code = color.code(:red, :bold) #: Array[Integer | Array[Integer]]
_c_names = color.style_names #: Array[Symbol]
_c_applied = color.apply_codes("hi", "\e[31m") #: String
_c_disabled = color.disable! #: false

# Pastel::ANSI
_fg = Pastel::ANSI.foreground?(31) #: bool
_bg = Pastel::ANSI.background?("42") #: bool
_st = Pastel::ANSI.style?(1) #: bool

# Pastel::ColorParser
_attr = Pastel::ColorParser.attribute_name(31) #: Symbol?
_cname = Pastel::ColorParser.color_name("31") #: Symbol?
Pastel::ColorParser.unpack_ansi(["31", 1]) { |_a, _n| nil }

# Pastel::DecoratorChain & Pastel::ColorResolver
chain = Pastel::DecoratorChain.empty.add(:red).add(:bold)
chain.each { |_s| nil }
_enum = chain.each #: Enumerator[Symbol, Array[Symbol]]
resolver = Pastel::ColorResolver.new(color)
_resolved = resolver.resolve(chain, "hello") #: Pastel::Detached | String

# Pastel::AliasImporter
importer = Pastel::AliasImporter.new(color, { "PASTEL_COLORS_ALIASES" => "custom=red.bold" })
_imported = importer.import #: Array[String]?
importer_env = Pastel::AliasImporter.new(color, ENV, $stderr)
importer_env.import
