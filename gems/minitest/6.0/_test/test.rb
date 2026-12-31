require "minitest"

class SampleTest < Minitest::Test
  def test_sample
    assert_equal 2, 1 + 1
    assert_nil nil
    refute_includes [1], 2
    skip "no more checks"
  end
end

Minitest.seed = 1

# @type var reporter: Minitest::CompositeReporter
reporter = Minitest::CompositeReporter.new
SampleTest.filter_runnable_methods
SampleTest.filter_runnable_methods({ include: "/sample/", exclude: "other" })
SampleTest.run(SampleTest, "test_sample", reporter)
SampleTest.run_suite(reporter)
Minitest::Test.run_suite(reporter)
Minitest.run_all_suites(reporter, { include: "sample" })
SampleTest.run_order == :random
SampleTest.with_info_handler {}

Minitest.clock_time
Minitest.filter_backtrace(caller)
Minitest.process_args
Minitest.load_plugins
Minitest.load(:pride)
Minitest.init_plugins({})
Minitest.after_run do end
