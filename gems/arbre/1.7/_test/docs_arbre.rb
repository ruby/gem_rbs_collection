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
