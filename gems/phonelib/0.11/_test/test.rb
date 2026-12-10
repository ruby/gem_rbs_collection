require "phonelib"

Phonelib::VERSION.upcase

Phonelib.default_country = "US"
Phonelib.default_country = :jp
Phonelib.default_country = ["US", :jp]
Phonelib.default_country = nil
Phonelib.default_country

Phonelib.extension_separator = ";"
Phonelib.extension_separator.upcase
Phonelib.extension_separate_symbols = "#;"
Phonelib.extension_separate_symbols = ["ext", "#"]
Phonelib.extension_separate_symbols = nil
Phonelib.extension_separate_symbols

Phonelib.parse_special = false
Phonelib.parse_special && true
Phonelib.strict_check = false
Phonelib.strict_check && true
Phonelib.ignore_plus = false
Phonelib.ignore_plus && true
Phonelib.sanitize_regex = "[^0-9]+"
Phonelib.sanitize_regex.upcase
Phonelib.strict_double_prefix_check = false
Phonelib.strict_double_prefix_check && true
Phonelib.double_zero_preference = :international
Phonelib.double_zero_preference = "national"
Phonelib.double_zero_preference.to_s
Phonelib.vanity_conversion = true
Phonelib.vanity_conversion && true
Phonelib.override_phone_data = nil
Phonelib.override_phone_data&.upcase

Phonelib.add_additional_regex(:us, :mobile, "999\\d{7}")
Phonelib.additional_regexes = [["US", :mobile, "999\\d{7}"]]
Phonelib.additional_regexes.keys
Phonelib.dump_additional_regexes.length
Phonelib.phone_data.keys
Phonelib.phone_ext_data.keys
Phonelib.eager_load!
Phonelib.skip_eager_loading!

Phonelib.valid?("+14155552671") && true
Phonelib.invalid?("invalid") && true
Phonelib.possible?("+14155552671") && true
Phonelib.impossible?("invalid") && true
Phonelib.valid_for_country?("4155552671", "US") && true
Phonelib.valid_for_country?("09012345678", :jp) && true
Phonelib.invalid_for_country?("4155552671", :jp) && true

# @type var phone: Phonelib::Phone
phone = Phonelib.parse("+1 (415) 555-2671;123")
phone = Phonelib.parse("090-1234-5678", :jp)
phone = Phonelib.parse(nil)

phone.original.upcase
phone.extension.upcase
phone.national_number&.upcase
phone.sanitized.upcase
phone.to_s.upcase
(phone == "+14155552671") && true
(phone == Phonelib.parse("+14155552671")) && true

phone.valid? && true
phone.invalid? && true
phone.possible? && true
phone.impossible? && true
phone.explicit_international_prefix? && true
phone.valid_for_country?(:us) && true
phone.invalid_for_country?("JP") && true

phone.e164&.upcase
phone.e164("")&.upcase
phone.international&.upcase
phone.international(false)&.upcase
phone.international(true, "00")&.upcase
phone.international("00")&.upcase
phone.national&.upcase
phone.national(false)&.upcase
phone.raw_national&.upcase
phone.full_e164.upcase
phone.full_international.upcase
phone.full_national.upcase
phone.tel_uri&.upcase
phone.fax_uri&.upcase
phone.area_code&.upcase
phone.local_number&.upcase
phone.country_code&.upcase

phone.type&.to_s
phone.types.first&.to_s
phone.possible_types.first&.to_s
phone.human_type&.upcase
phone.human_types.first&.upcase
phone.country&.upcase
phone.valid_country&.upcase
phone.countries.first&.upcase
phone.valid_countries.first&.upcase

phone.geo_name&.upcase
phone.timezone&.upcase
phone.timezones.first&.upcase
phone.carrier&.upcase
phone.valid_country_name&.upcase

# @type var result: Phonelib::ValidationResult
result = phone.validation
result = phone.validation(possible: true, types: [:mobile, :fixed_line], countries: ["US", :jp], extensions: false)
result.phone.to_s
result.possibility.to_s
result.valid? && true
result.invalid? && true
result.error&.code&.to_s
result.error&.i18n_key&.to_s
result.error&.message&.upcase
result.error&.details&.keys

# @type var errors: Phonelib::Errors
errors = phone.errors
errors = result.errors
errors.empty? && true
errors.size + 1
errors.first&.code
errors.details.length
errors.messages.first&.upcase
errors.full_messages.first&.upcase
errors.each { |err| err.message.upcase }
errors.map(&:code)
