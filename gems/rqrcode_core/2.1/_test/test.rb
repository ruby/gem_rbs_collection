require "rqrcode_core"

RQRCodeCore::VERSION.upcase
RQRCodeCore::QRMODE[:mode_number]&.+(1)
RQRCodeCore::QRMODE_NAME[:number]&.to_sym
RQRCodeCore::QRERRORCORRECTLEVEL[:h]&.+(1)
RQRCodeCore::QRMASKPATTERN[:pattern000]&.+(1)
RQRCodeCore::QRPOSITIONPATTERNLENGTH + 1
RQRCodeCore::QRFORMATINFOLENGTH + 1
RQRCodeCore::QRMAXBITS[:l]&.first&.+(1)
RQRCodeCore::ALPHANUMERIC.first&.upcase
RQRCodeCore::NUMERIC.first&.upcase

RQRCodeCore::QRUtil::ARCH_BITS + 1
RQRCodeCore::QRUtil.max_size + 1

RQRCodeCore::QRNumeric.valid_data?("12345") && true
RQRCodeCore::QRNumeric.new("12345")

RQRCodeCore::QRAlphanumeric.valid_data?("HELLO 123") && true
RQRCodeCore::QRAlphanumeric.new("HELLO 123")

segment = RQRCodeCore::QRSegment.new(data: "12345")
segment_with_mode = RQRCodeCore::QRSegment.new(data: "HELLO", mode: :alphanumeric)
segment_with_str_mode = RQRCodeCore::QRSegment.new(data: "hello", mode: "byte_8bit")
segment.data.upcase
segment.mode.to_sym
segment.size(1) + 1
segment.header_size(1) + 1
segment.content_size + 1

qr = RQRCodeCore::QRCode.new("https://example.com")
qr_opts = RQRCodeCore::QRCode.new("HELLO WORLD", size: 2, max_size: 10, level: :m, mode: :alphanumeric)
qr_str_opts = RQRCodeCore::QRCode.new("12345", level: "l", mode: "number")
qr_hash_opts = RQRCodeCore::QRCode.new("hello", { size: 3, level: :q })
qr_segment = RQRCodeCore::QRCode.new(segment_with_mode)
qr_multi = RQRCodeCore::QRCode.new([
  { data: "byteencoded", mode: :byte_8bit },
  { data: "A1", mode: :alphanumeric },
  { data: "123", mode: :number }
])

qr.modules.each do |row|
  row.each do |col|
    col ? "#" : " "
  end
end
qr.module_count + 1
qr.version + 1
qr.checked?(0, 0) && true
qr.dark?(0, 0) && true
qr.to_s.upcase
qr.to_s(dark: "E", light: "Q", quiet_zone_size: 2).upcase
qr.to_s({ dark: "#", light: " " }).upcase
qr.inspect.upcase
qr.error_correction_level.to_sym
qr.multi_segment? && true
qr.mode.to_sym
qr_opts.version + 1
qr_str_opts.version + 1
qr_hash_opts.version + 1
qr_segment.version + 1
qr_multi.multi_segment? && true
segment_with_str_mode.data.upcase

begin
  raise RQRCodeCore::QRCodeArgumentError, "invalid"
rescue RQRCodeCore::QRCodeArgumentError => e
  e.message.upcase
end

begin
  raise RQRCodeCore::QRCodeRunTimeError, "overflow"
rescue RQRCodeCore::QRCodeRunTimeError => e
  e.message.upcase
end
