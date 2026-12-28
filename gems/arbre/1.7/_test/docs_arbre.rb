# Builder DSL as shown in Arbre's README and ActiveAdmin's Arbre components page.
require "arbre"

Arbre::Context.new do
  h2 "Why is Arbre awesome?"

  ul do
    li "The DOM is implemented in ruby"
    li "You can create object oriented views"
    li "Templates suck"
  end

  table do
    thead do
      tr do
        %w[Sunday Monday].each &method(:th)
      end
    end
    tbody do
    end
  end

  form do
    select do
      option "a", value: "a"
    end
    input type: "checkbox", name: "x"
    label "X", for: "x"
    button "Go"
  end

  div class: "box" do
    i class: "icon"
    time "now"
  end
end

class AdminPost < Arbre::Component
  builder_method :admin_post

  def build(title, attributes = {})
    super(attributes)
    add_class "post"
    set_attribute :data_title, title
    remove_class "draft"
    self.id = "post" unless id
    h3 title
  end
end

Arbre::Context.new do |context|
  div.add_class :box
  context.div
end

# Assigns and helpers come from the application.
Arbre::Context.new({ title: "Hello", "count" => 2 }, Object.new) do
  h1 assigns[:title]
end
Arbre::Context.new(nil)

# Each tag has its own class.
class Badge < Arbre::Component
  builder_method :badge

  def build(label)
    super()
    @heading = h2(label)
    text_node "!"
  end

  # @dynamic heading
  attr_reader :heading
end

# Reading the tree.
Arbre::Context.new do
  list = ul class: "menu" do
    li "Home", class: "active"
  end
  list.class_list.include?("menu")
  list.children.first&.tag_name&.upcase
  list.find_first_ancestor(Arbre::HTML::Div)&.add_class("has-menu")
  list.get_elements_by_class_name("active").each { |item| item.parent&.children? }
  list.get_attribute(:title).to_s
  title = list.get_attribute(:title)
  title.upcase if title.is_a?(String)
  list.id!.upcase
  within(list) { li "About" }
  insert_tag(Badge, "New").heading.add_class("title")
  (h1("a") + h2("b")).to_s.html_safe?
end.to_s.bytesize

# A component which writes its own tags and ids.
class Card < Arbre::Component
  builder_method :card

  def build(record)
    super()
    div id: dom_id_for(record), class: dom_class_name_for(record)
  end

  def to_s
    "#{opening_tag}#{content}#{closing_tag}<hr>".html_safe
  end

  private

  def default_id_for_prefix
    "card"
  end

  def closing_tag
    "<!-- card --></div>"
  end
end
