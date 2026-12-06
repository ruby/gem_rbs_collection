require "vite_rails"

_version = ViteRails::VERSION #: String

# @type var engine_class: singleton(Rails::Engine)
engine_class = ViteRails::Engine
engine_class.name

# @type var view: ActionView::Base
view = ActionView::Base.empty

_client = view.vite_client_tag #: ActiveSupport::SafeBuffer?
_client_custom = view.vite_client_tag(crossorigin: "use-credentials", nonce: true) #: ActiveSupport::SafeBuffer?
_refresh = view.vite_react_refresh_tag #: ActiveSupport::SafeBuffer?
_refresh_nonce = view.vite_react_refresh_tag(nonce: false) #: ActiveSupport::SafeBuffer?

_path = view.vite_asset_path("application.js") #: String
_path_typed = view.vite_asset_path(:application, type: :stylesheet) #: String
_url = view.vite_asset_url("images/logo.png") #: String

_js = view.vite_javascript_tag("application") #: ActiveSupport::SafeBuffer
_js_opts = view.vite_javascript_tag("application", "extra", type: "module", skip_preload_tags: true, skip_style_tags: true, crossorigin: "anonymous", media: "screen", defer: true) #: ActiveSupport::SafeBuffer
_ts = view.vite_typescript_tag("application", skip_preload_tags: true) #: ActiveSupport::SafeBuffer
_css = view.vite_stylesheet_tag("application", media: "all") #: ActiveSupport::SafeBuffer
_img = view.vite_image_tag("images/logo.png", alt: "Logo", srcset: { "images/logo-2x.png" => "2x" }) #: ActiveSupport::SafeBuffer
_pic = view.vite_picture_tag("images/logo.avif", "images/logo.png", image: { alt: "Logo" }) #: ActiveSupport::SafeBuffer
_pic_block = view.vite_picture_tag("images/logo.png") { view.vite_image_tag("images/logo.png") } #: ActiveSupport::SafeBuffer
