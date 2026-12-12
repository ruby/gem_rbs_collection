require "rqrcode"

# @type var version: String
version = RQRCode::VERSION

qr = RQRCode::QRCode.new("https://example.com", level: :h, size: 4, mode: :byte_8bit, max_size: 40)
# @type var text: String
text = qr.to_s(dark: "x", light: " ", quiet_zone_size: 2)
# @type var modules: Array[Array[bool]]
modules = qr.modules
_ = qr.qrcode

segments_qr = RQRCode::QRCode.new([{ data: "12345", mode: :number }, { data: "ABC", mode: :alphanumeric }])
segments_qr.to_s

# @type var svg: String
svg = qr.as_svg(
  color: "000",
  fill: :white,
  offset: 4,
  offset_x: 10,
  offset_y: 20,
  shape_rendering: "crispEdges",
  module_size: 11,
  standalone: true,
  use_path: true,
  viewbox: true,
  svg_attributes: { id: "qr" }
)
svg_opts = { offset_x: 2, offset_y: 4, color: :currentColor }
# @type var svg2: String
svg2 = qr.as_svg(svg_opts)

# @type var png: ChunkyPNG::Image
png = qr.as_png(
  bit_depth: 1,
  border_modules: 4,
  color_mode: ChunkyPNG::COLOR_GRAYSCALE,
  color: "black",
  file: nil,
  fill: "white",
  module_px_size: 6,
  resize_exactly_to: 120,
  resize_gte_to: false,
  size: nil
)
png_opts = { size: 120, border_modules: 4 }
# @type var png2: ChunkyPNG::Image
png2 = qr.as_png(png_opts)

# @type var ansi: String
ansi = qr.as_ansi(
  light: "\033[47m",
  dark: "\033[40m",
  fill_character: "  ",
  quiet_zone_size: 4
)
ansi_opts = { quiet_zone_size: 2 }
# @type var ansi2: String
ansi2 = qr.as_ansi(ansi_opts)

# @type var html: String
html = qr.as_html
