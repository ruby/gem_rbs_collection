# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "tsort"

class Graph
  include TSort

  def initialize(graph)
    @graph = graph
  end

  def tsort_each_node(&block)
    @graph.each_key(&block)
  end

  def tsort_each_child(node, &block)
    @graph.fetch(node).each(&block)
  end
end

# @type var hash: Hash[Integer, Array[Integer]]
hash = { 1 => [2, 3], 2 => [3], 3 => [], 4 => [] }

graph = Graph.new(hash)
graph.tsort
graph.tsort_each { |node| node }
graph.strongly_connected_components
graph.each_strongly_connected_component { |nodes| nodes }
graph.each_strongly_connected_component_from(1) { |nodes| nodes }

# @type var each_node: ^() { (Integer) -> void } -> void
each_node = ->(&block) { hash.each_key(&block) }
# @type var each_child: ^(Integer) { (Integer) -> void } -> void
each_child = ->(node, &block) { hash.fetch(node).each(&block) }

TSort.tsort(each_node, each_child)
TSort.tsort_each(each_node, each_child) { |node| node }
TSort.strongly_connected_components(each_node, each_child)
TSort.each_strongly_connected_component(each_node, each_child) { |nodes| nodes }
TSort.each_strongly_connected_component_from(1, each_child) { |nodes| nodes }

begin
  Graph.new({ 1 => [2], 2 => [1] }).tsort
rescue TSort::Cyclic => e
  e.message
end
