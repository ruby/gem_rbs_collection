# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "net/smtp"

# TLS options of `Net::SMTP.new`
Net::SMTP.new("localhost", nil, tls: true, tls_verify: false, tls_hostname: "mail.example.com", ssl_context_params: { ca_file: "ca.pem" })
Net::SMTP.new("localhost", 587, tls: false, starttls: :always)

# `Net::SMTP.start` with keyword arguments
Net::SMTP.start("localhost", 25, helo: "example.com", user: "user", secret: "secret", authtype: :plain)
Net::SMTP.start("localhost", 25, user: "user", password: "secret", authtype: :login, tls: false, starttls: false)
Net::SMTP.start("localhost", 25, tls_verify: true, tls_hostname: nil, ssl_context_params: nil) { |smtp| smtp }

# `Net::SMTP.start` with positional arguments
Net::SMTP.start("localhost", 25, "example.com", "user", "secret", :plain)

# `Net::SMTP#start`
Net::SMTP.new("localhost", 25).start(helo: "example.com", user: "user", secret: "secret", authtype: :plain)
Net::SMTP.new("localhost", 25).start("example.com", "user", "secret", :plain)

# `Net::SMTP#start` returns the value of the block
# @type var size: Integer
size = Net::SMTP.new("localhost", 25).start { |smtp| 1 }

# The response of an error is a `Net::SMTP::Response`
# @type var response_of: ^(Net::SMTPServerBusy) -> Net::SMTP::Response
response_of = ->(error) { error.response }
begin
  Net::SMTP.start("localhost", 25)
rescue Net::SMTPServerBusy => error
  response_of.call(error).is_a?(Net::SMTP::Response)
end
