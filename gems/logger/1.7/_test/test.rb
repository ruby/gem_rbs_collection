# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "logger"

# `reraise_write_errors:` and `skip_header:` of `Logger.new`
logger = Logger.new("example.log", reraise_write_errors: [IOError], skip_header: true)

# `Logger#reopen` returns self
# @type var reopened: Logger
reopened = logger.reopen
reopened = logger.reopen($stdout)
reopened = logger.reopen("example.log")
reopened = logger.reopen("example.log", "daily")
reopened = logger.reopen("example.log", 3, 1024 * 1024)
reopened = logger.reopen(nil, shift_period_suffix: "%Y-%m-%d", binmode: true)

# `Logger#with_level` returns the value of the block
# @type var size: Integer
size = logger.with_level(:debug) { 1 }
size = logger.with_level("info") { 2 }
size = logger.with_level(Logger::WARN) { 3 }
