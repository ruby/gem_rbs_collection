require "web-console"

_version = WebConsole::VERSION #: String
_deprecator = WebConsole.deprecator #: ActiveSupport::Deprecation
_logger = WebConsole.logger

# Permissions
perms = WebConsole::Permissions.new(["192.168.0.0/16", IPAddr.new("10.0.0.0/8")])
_allowed = perms.include?("127.0.0.1") #: bool
_allowed_ip = perms.include?(IPAddr.new("10.0.0.1")) #: bool
_perms_str = perms.to_s #: String

# Evaluator & Context & SourceLocation
evaluator = WebConsole::Evaluator.new(binding)
_eval_out = evaluator.eval("1 + 1") #: String
_cleaner = WebConsole::Evaluator.cleaner #: ActiveSupport::BacktraceCleaner

ctx = WebConsole::Context.new(binding)
_ctx_global = ctx.extract #: Array[Array[untyped]]
_ctx_local = ctx.extract("String") #: Array[Array[untyped]]

loc = WebConsole::SourceLocation.new(binding)
_path = loc.path #: String?
_lineno = loc.lineno #: Integer?

# Session
session = WebConsole::Session.new([[binding]])
_sid = session.id #: String
_found = WebConsole::Session.find(_sid) #: WebConsole::Session?
_sout = session.eval("2 + 2") #: String
_sctx = session.context(nil) #: Array[Array[untyped]]
_from_nil = WebConsole::Session.from({}) #: WebConsole::Session?

# Injector
injector = WebConsole::Injector.new(["<html><body>hi</body></html>"], { "content-type" => "text/html" })
_injected_body, _injected_headers = injector.inject("<script></script>")

# Middleware & Template & Request
_mount = WebConsole::Middleware.mount_point #: String
_whiny = WebConsole::Middleware.whiny_requests #: bool
_tpaths = WebConsole::Template.template_paths #: Array[String]
_rperms = WebConsole::Request.permissions #: WebConsole::Permissions

# Kernel#console and Binding#console
_k = console(binding) #: nil
Thread.current[:__web_console_binding] = nil
_b = binding.console #: nil
Thread.current[:__web_console_binding] = nil
