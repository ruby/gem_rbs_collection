require "itaiji"

_version = Itaiji::VERSION #: String

converter = Itaiji::Converter.new
_seijitai = converter.seijitai("齊藤正澔") #: String
_itaiji = converter.itaiji("斉藤正浩") #: String

_conversions = Itaiji::Conversions #: Module
