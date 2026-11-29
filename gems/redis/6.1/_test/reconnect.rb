Redis.new(:reconnect_attempts => 10)

Redis.new(
  :reconnect_attempts => [0, 0.25, 1],
)
