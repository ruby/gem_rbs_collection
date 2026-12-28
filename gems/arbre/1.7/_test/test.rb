require "arbre"

class CustomComponent < Arbre::Component
  builder_method :custom_component
end

class Greeting < Arbre::Component
  builder_method :greeting

  def build(name)
    div class: "greeting" do
      h1 "Hello"
      para name
      ul do
        li { a "Home", href: "/" }
      end
      text_node name
    end
  end
end
