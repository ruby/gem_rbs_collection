require "trailblazer-option"

class Step
  def with_positional_and_keywords(options, a: nil, **more_options)
    [options, a, more_options]
  end
end

class CallMe
  def self.call(message:, **)
    message
  end
end

# @type var version: String
version = Trailblazer::Option::VERSION

# @type var method_option: Trailblazer::Option::evaluator
method_option = Trailblazer::Option(:with_positional_and_keywords)
method_option.call({ a: 1 }, keyword_arguments: { a: 2, b: 3 }, exec_context: Step.new)
method_option.({ a: 1 }, keyword_arguments: { a: 2, b: 3 }, exec_context: Step.new) { |x| x }

# @type var proc_option: Trailblazer::Option::evaluator
proc_option = Trailblazer::Option(-> { object_id })
proc_option.(exec_context: Object.new)

# @type var callable_option: Trailblazer::Option::evaluator
callable_option = Trailblazer::Option.build(CallMe)
callable_option.(keyword_arguments: { message: "hello!" }, exec_context: nil)

Trailblazer::Option.call!(CallMe, keyword_arguments: { message: "hello!" })
Trailblazer::Option.call!([1, 2, 3], signal: :map) { |i| [i] }
Trailblazer::Option.evaluate_callable(CallMe, keyword_arguments: { message: "hello!" })
Trailblazer::Option.evaluate_proc(->(a) { a }, 1, exec_context: Object.new)
Trailblazer::Option.evaluate_method(:object_id, exec_context: Object.new)
