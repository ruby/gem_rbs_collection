# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "solid_cable"

SolidCable::VERSION.upcase

config = SolidCable.configure(
  polling_interval: "0.2.seconds",
  message_retention: "1.day",
  autotrim: true,
  trim_batch_size: 200,
  silence_polling: true,
  use_skip_locked: true,
  reconnect_attempts: 3,
  writer_batch_size: 8,
  writer_batch_delay: "0.005.seconds",
  encrypt: false
)

config.connects_to.keys
config.silence_polling?
config.polling_interval.to_i
config.message_retention.to_i
config.autotrim?
config.trim_batch_size + 1
config.use_skip_locked
config.reconnect_attempts.length
config.writer_batch_size + 1
config.writer_batch_delay.to_i
config.encrypt?
config.encryption_context_properties&.keys

SolidCable.configuration.trim_batch_size + 1
SolidCable.polling_interval.to_i
SolidCable.message_retention.to_i
SolidCable.autotrim?
SolidCable.silence_polling?
SolidCable.trim_batch_size + 1
SolidCable.use_skip_locked
SolidCable.reconnect_attempts.length
SolidCable.writer_batch_size + 1
SolidCable.writer_batch_delay.to_i
SolidCable.encrypt?
SolidCable.encryption_context_properties&.keys
SolidCable.reset_configuration!

SolidCable::Trimming::TRIM_MULTIPLIER + 1

broadcaster = SolidCable::BatchedBroadcaster.new(batch_size: 4, batch_delay: 0.01)
broadcaster.broadcast("chat_1", '{"body":"hello"}')
broadcaster.shutdown

msg = SolidCable::BatchedBroadcaster::Message.new(channel: "chat_1", payload: "hi")
msg.channel&.upcase
msg.payload&.upcase

begin
  raise SolidCable::BatchedBroadcaster::Stopped, "stopped"
rescue SolidCable::BatchedBroadcaster::Stopped => e
  e.message.upcase
end

SolidCable::Record.non_blocking_lock
SolidCable::Message.trimmable
SolidCable::Message.broadcastable([123], 0)
SolidCable::Message.broadcast("chat_1", "hello")
SolidCable::Message.broadcast_batch([msg])
SolidCable::Message.channel_hash_for("chat_1") + 1

SolidCable::TrimJob.new.perform(trim_batch_size: 50) + 1

adapter = ActionCable::SubscriptionAdapter::SolidCable.new(nil)
adapter.broadcast("chat_1", "hello")
adapter.subscribe("chat_1", ->(data) { data }, -> { nil })
adapter.unsubscribe("chat_1", ->(data) { data })
adapter.shutdown
