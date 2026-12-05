require "inertia_rails"

_version = InertiaRails::VERSION #: String

InertiaRails.configure do |config|
  config.version = "1.0"
  config.encrypt_history = true
  config.always_include_errors_hash = true
  config.use_script_element_for_initial_page = true
  config.use_data_inertia_head_attribute = true
  config.ssr_enabled = false
  config.ssr_timeout = 10
  config.xsrf_cookie_refresh = :always
  config.flash_keys = [:notice, :alert]
end

cfg = InertiaRails.configuration #: InertiaRails::Configuration
_timeout = cfg.ssr_timeout #: Float
_xsrf = cfg.xsrf_cookie_refresh #: Symbol
_head_attr = cfg.head_attribute #: Symbol
_meta_prop = cfg.meta_prop #: Symbol
_path = cfg.component_path_resolver(path: "users", action: "index") #: String
_merged = cfg.merge(InertiaRails::Configuration.new(encrypt_history: false)) #: InertiaRails::Configuration

# Props
_always = InertiaRails.always { "always" } #: InertiaRails::AlwaysProp
_opt = InertiaRails.optional { "optional" } #: InertiaRails::OptionalProp
_once = InertiaRails.once(key: "plans", expires_in: 60) { ["pro"] } #: InertiaRails::OnceProp
_once_flag = _once.once? #: bool
_once_fresh = _once.fresh? #: bool
_once_exp = _once.expires_at #: Integer?

_merge = InertiaRails.merge(match_on: "id") { [1, 2] } #: InertiaRails::MergeProp
_is_merge = _merge.merge? #: bool
_is_deep = _merge.deep_merge? #: bool

_deep = InertiaRails.deep_merge(match_on: "id") { { a: 1 } } #: InertiaRails::MergeProp
_defer = InertiaRails.defer(group: "sidebar", rescue: true) { "data" } #: InertiaRails::DeferProp
_defer_group = _defer.group #: String
_defer_flag = _defer.deferred? #: true
_defer_rescue = _defer.rescue? #: bool

_cached = InertiaRails.cache("nav") { ["home"] } #: InertiaRails::CachedProp
_is_cached = _cached.cached? #: bool

_scroll = InertiaRails.scroll(defer: true, group: "feed") { [1, 2, 3] } #: InertiaRails::ScrollProp
_scroll_def = _scroll.deferred? #: bool

_live = InertiaRails.live("chat_room", throttle: 100) { ["msg"] } #: InertiaRails::LiveProp
_is_live = _live.live? #: bool

# MetaTag & MetaTagBuilder
meta = InertiaRails::MetaTagBuilder.new
meta.add({ title: "Home" }).add([{ name: "description", content: "Welcome" }])
_title = meta.title #: String?
_tags = meta.meta_tags #: Array[InertiaRails::MetaTag]
_json = _tags.first&.as_json #: Hash[Symbol, untyped]?
meta.remove("title").clear

# RawJson
raw = InertiaRails::RawJson.new('{"ok":true}')
_raw_json = raw.to_json #: String

# Errors
ssr_err = InertiaRails::SSRError.from_response({ "error" => "boom", "type" => "TypeError" })
_ssr_type = ssr_err.type #: String?
_precog_err = InertiaRails::DoublePrecognitionError.new

# Controller DSL
class InertiaTestController < ActionController::Base
  inertia_config encrypt_history: true
  inertia_share app_name: "Demo"
  inertia_share do
    { current_time: Time.now.to_s }
  end
  use_inertia_instance_props

  def index
    inertia_meta.add({ title: "Index" })
    _is_inertia = request.inertia? #: bool
    _is_partial = request.inertia_partial? #: bool
    _is_precog = request.inertia_precognitive? #: bool
    _validate_only = request.inertia_precognitive_validate_only #: Array[String]?
    flash.inertia[:toast] = "Saved"
    _toast = flash.inertia[:toast]
    _flash_h = flash.inertia.to_h #: Hash[String, untyped]
  end
end
