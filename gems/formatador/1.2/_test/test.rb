require "formatador"

# @type var version: String
version = Formatador::VERSION
# @type var code: String?
code = Formatador::STYLES[:red]
Formatador::PARSE_REGEX.match?("[red]")
Formatador::INDENT_REGEX.match?("[indent]")

# @type var displayed: nil
displayed = Formatador.display("[green]Hello[/] ")
displayed = Formatador.display_line("[bold]World[/]")
displayed = Formatador.display_line
displayed = Formatador.display_lines(["one", "two"])
displayed = Formatador.display_lines("one")
displayed = Formatador.new_line
displayed = Formatador.redisplay("working", 40)
displayed = Formatador.redisplay_line("done")
displayed = Formatador.set_title("formatador")

# @type var progress: nil
progress = Formatador.redisplay_progressbar(5, 10, color: "green", width: 20)

rows = [
  { name: "Joe", meal: { main_dish: "Burger", drink: "water" } },
  { name: "Bill", meal: { main_dish: "Chicken", drink: "soda" } }
]
# @type var table: nil
table = Formatador.display_table(rows)
table = Formatador.display_table(rows, [:name, :"meal.drink"])
table = Formatador.display_table([{ "count" => 12_345 }], numeric_rjust: true)
table = Formatador.display_table(rows) { |_a, _b| 0 }
split_rows = [{ a: 1 }, :split, { a: 2 }]
table = Formatador.display_compact_table(split_rows, [:a])

# @type var parsed: String
parsed = Formatador.parse("[red]error[/]")

# @type var value: Integer
value = Formatador.indent { 1 }

formatador = Formatador.new
# @type var shown: nil
shown = formatador.display_line("one level of indentation")
# @type var line_count: Integer
line_count = formatador.indent do
  formatador.display_line("two levels of indentation")
  2
end
shown = formatador.display_lines(%w[a b])
shown = formatador.display_table([{ a: 1 }], nil, numeric_rjust: true)
shown = formatador.redisplay_progressbar(1.5, 3.0, started_at: Time.now, new_line: false)
# @type var stripped: String
stripped = formatador.strip("[red]x[/]")
parsed = formatador.parse("[_blue_]x[/]")
parsed = formatador.indentation

# @type var bar: Formatador::ProgressBar
bar = Formatador::ProgressBar.new(3, color: "light_blue") { |b| b.opts[:color] = "green" }
# @type var incremented: nil
incremented = bar.increment
incremented = bar.increment(2)
# @type var current: Integer
current = bar.current
value = bar.total
bar.current = 0
bar.total = 10
bar.opts = { width: 30 }
Formatador::ProgressBar.new("100").total.zero?
