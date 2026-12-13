require "memo_wise"

class MemoWiseExample
  prepend MemoWise

  def no_args
    42
  end
  memo_wise :no_args

  def with_positional(name)
    name.upcase
  end
  memo_wise :with_positional

  def with_keyword(count:)
    count * 2
  end
  memo_wise :with_keyword

  def with_mixed(name, count:)
    "#{name}:#{count}"
  end
  memo_wise :with_mixed

  def self.class_value(x)
    x + 1
  end
  memo_wise self: :class_value

  def self.class_no_args
    "hello"
  end
  memo_wise({ self: :class_no_args })
end

MemoWise::VERSION.upcase

example = MemoWiseExample.new
example.no_args + 1
example.with_positional("a").upcase
example.with_keyword(count: 3) + 1
example.with_mixed("a", count: 2).upcase

example.preset_memo_wise(:no_args) { 100 }
example.preset_memo_wise(:with_positional, "a") { "A" }
example.preset_memo_wise(:with_keyword, count: 3) { 6 }
example.preset_memo_wise(:with_mixed, "a", count: 2) { "A:2" }

example.reset_memo_wise(:no_args)
example.reset_memo_wise(:with_positional, "a")
example.reset_memo_wise(:with_keyword, count: 3)
example.reset_memo_wise(:with_mixed, "a", count: 2)
example.reset_memo_wise(:with_positional)
example.reset_memo_wise(nil)
example.reset_memo_wise

MemoWiseExample.class_value(1) + 1
MemoWiseExample.class_no_args.upcase

MemoWiseExample.preset_memo_wise(:class_value, 1) { 99 }
MemoWiseExample.preset_memo_wise(:class_no_args) { "world" }

MemoWiseExample.reset_memo_wise(:class_value, 1)
MemoWiseExample.reset_memo_wise(:class_value)
MemoWiseExample.reset_memo_wise(nil)
MemoWiseExample.reset_memo_wise
