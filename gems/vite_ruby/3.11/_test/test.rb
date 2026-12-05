require "vite_ruby"

_version = ViteRuby::VERSION #: String
_prefix = ViteRuby::ENV_PREFIX #: String

vite = ViteRuby.new(root: Dir.pwd, mode: "production", skip_compatibility_check: true)
_logger = vite.logger #: Logger
_env = vite.env #: Hash[String, String]
_dev = vite.dev_mode? #: bool
_proxy = vite.run_proxy? #: bool
_running = vite.dev_server_running? #: bool

cfg = vite.config #: ViteRuby::Config
_origin = cfg.origin #: String
_protocol = cfg.protocol #: String
_hwp = cfg.host_with_port #: String
_mode = cfg.mode #: String
_port = cfg.port #: Integer
_https = cfg.https #: bool
_root = cfg.root #: Pathname
_src_dir = cfg.source_code_dir #: String
_out_dir = cfg.build_output_dir #: Pathname
_ep_dir = cfg.resolved_entrypoints_dir #: Pathname
_cache_dir = cfg.vite_cache_dir #: Pathname
_to_env = cfg.to_env #: Hash[String, String]
_watched = cfg.watched_paths #: Array[String]
_within = cfg.within_root { 123 } #: Integer

_digest = vite.digest #: String
_builder = vite.builder #: ViteRuby::Builder
_last = _builder.last_build_metadata #: ViteRuby::Build
_stale = _last.stale? #: bool
_fresh = _last.fresh? #: bool
_json = _last.to_json #: String

_manifest = vite.manifest #: ViteRuby::Manifest
_refreshed = _manifest.refresh #: Hash[String, untyped]
_client = _manifest.vite_client_src #: String?
_preamble = _manifest.react_refresh_preamble #: String?
_code = _manifest.react_preamble_code #: String?

_commands = vite.commands #: ViteRuby::Commands

_err = ViteRuby::MissingExecutableError.new("not found")
_emsg = _err.message #: String
_entry_err = ViteRuby::MissingEntrypointError.new(
  file_name: "application.js",
  last_build: _last,
  manifest: _refreshed,
  config: cfg
)
_causes = _entry_err.possible_causes(_last) #: String
