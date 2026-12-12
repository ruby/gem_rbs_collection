require "browser"

# @type var version: String
version = Browser::VERSION
# @type var root: Pathname
root = Browser.root
_ = Browser.user_agent_size_limit
_ = Browser.accept_language_size_limit

ua = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 Chrome/120.0.0.0 Safari/537.36"
browser = Browser.new(ua, accept_language: "en-US,en;q=0.9")

# @type var meta: Array[String]
meta = browser.meta
# @type var langs: Array[Browser::AcceptLanguage]
langs = browser.accept_language
if (lang = langs.first)
  # @type var code: String?
  code = lang.code
  # @type var region: String?
  region = lang.region
  # @type var full: String
  full = lang.full
  # @type var name: String?
  name = lang.name
  # @type var quality: Float
  quality = lang.quality
  # @type var part: String
  part = lang.part
end

browser.bot?
browser.chrome?
browser.chromium_based?
browser.core_media?
browser.duck_duck_go?
browser.edge?
browser.electron?
browser.epiphany?
browser.facebook?
browser.firefox?
browser.full_version
browser.ie?
browser.ie?(6)
browser.ie?([">8", "<10"])
browser.instagram?
browser.known?
browser.unknown?
browser.micro_messenger?
browser.name
browser.nokia?
browser.opera?
browser.opera_mini?
browser.otter?
browser.phantom_js?
browser.proxy?
browser.quicktime?
browser.safari?
browser.safari_webapp_mode?
browser.samsung_browser?
browser.snapchat?
browser.to_a
browser.to_s
browser.uc_browser?
browser.version
browser.webkit?
browser.webkit_full_version
browser.yandex?
browser.yandex_browser?
browser.wechat?
browser.qq?
browser.weibo?
browser.alipay?
browser.huawei_browser?
browser.miui_browser?
browser.maxthon?
browser.sputnik?
browser.sougou_browser?
browser.google_search_app?
browser.compatibility_view?
browser.msie_full_version
browser.msie_version

browser.bot.name
browser.bot.search_engine?
browser.bot.bot?
browser.bot.why?
Browser::Bot.why?(ua)

browser.device.id
browser.device.name
browser.device.unknown?
browser.device.blackberry_playbook?
browser.device.console?
browser.device.ipad?
browser.device.iphone?
browser.device.ipod_touch?
browser.device.kindle?
browser.device.kindle_fire?
browser.device.mobile?
browser.device.nintendo?
browser.device.playstation?
browser.device.ps3?
browser.device.ps4?
browser.device.psp?
browser.device.silk?
browser.device.surface?
browser.device.tablet?
browser.device.tv?
browser.device.vita?
browser.device.wii?
browser.device.wiiu?
browser.device.samsung?
browser.device.switch?
browser.device.xbox?
browser.device.xbox_360?
browser.device.xbox_one?

browser.platform.id
browser.platform.name
browser.platform.version
browser.platform.to_s
browser.platform.adobe_air?
browser.platform.android?
browser.platform.android?(4.2)
browser.platform.android_app?
browser.platform.android_webview?
browser.platform.blackberry?
browser.platform.blackberry?(10)
browser.platform.chrome_os?
browser.platform.firefox_os?
browser.platform.ios?
browser.platform.ios?(9)
browser.platform.ios_app?
browser.platform.ios_webview?
browser.platform.linux?
browser.platform.mac?
browser.platform.unknown?
browser.platform.windows10?
browser.platform.windows7?
browser.platform.windows8?
browser.platform.windows8_1?
browser.platform.windows?
browser.platform.windows_mobile?
browser.platform.windows_phone?
browser.platform.windows_rt?
browser.platform.windows_touchscreen_desktop?
browser.platform.windows_vista?
browser.platform.windows_wow64?
browser.platform.windows_x64?
browser.platform.windows_x64_inclusive?
browser.platform.windows_xp?
browser.platform.kai_os?
