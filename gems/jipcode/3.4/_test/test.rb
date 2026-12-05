require "jipcode"

_version = Jipcode::VERSION #: String
_path = Jipcode::ZIPCODE_PATH #: String
_prefs = Jipcode::PREFECTURE_CODE #: Hash[Integer, String]

_basic = Jipcode.locate("1000001") #: Array[Jipcode::address]
_with_opts = Jipcode.locate("1000001", prefecture_code: true, kana: true) #: Array[Jipcode::address]
_with_hash = Jipcode.locate("1000001", { prefecture_code: true }) #: Array[Jipcode::address]
_missing = Jipcode.locate(nil) #: Array[Jipcode::address]

_row = ["1000001", "東京都", "千代田区", "千代田", "トウキョウト", "チヨダク", "チヨダ"] #: Array[String?]
_addr = Jipcode.basic_address_from(_row) #: Hash[Symbol, String?]
_ext = Jipcode.extended_address_from(_row, prefecture_code: true, kana: true) #: Jipcode::address
