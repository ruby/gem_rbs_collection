require "active_storage_validations"
require "active_storage_validations/matchers"

_version = ActiveStorageValidations::VERSION

ActiveStorageValidations.configure do |config|
  config.infer_file_field_accept = false
  config.command_timeout = 5
  _infer = config.infer_file_field_accept
  _timeout = config.command_timeout
end

_attached_sym = ActiveStorageValidations::AttachedValidator.to_sym
_size_checks = ActiveStorageValidations::BaseComparisonValidator::AVAILABLE_CHECKS
_size_errors = ActiveStorageValidations::SizeValidator::ERROR_TYPES
_total_size_errors = ActiveStorageValidations::TotalSizeValidator::ERROR_TYPES
_limit_errors = ActiveStorageValidations::LimitValidator::ERROR_TYPES
_ct_errors = ActiveStorageValidations::ContentTypeValidator::ERROR_TYPES
_dim_errors = ActiveStorageValidations::DimensionValidator::ERROR_TYPES
_ar_errors = ActiveStorageValidations::AspectRatioValidator::ERROR_TYPES
_dur_errors = ActiveStorageValidations::DurationValidator::ERROR_TYPES
_pages_errors = ActiveStorageValidations::PagesValidator::ERROR_TYPES
_proc_errors = ActiveStorageValidations::ProcessableFileValidator::ERROR_TYPES
_audio_errors = ActiveStorageValidations::WithAudioValidator::ERROR_TYPES

_vips_blocked = ActiveStorageValidations::ProcessableFileValidator.vips_untrusted_operations_blocked?
ActiveStorageValidations::ProcessableFileValidator.reset_vips_untrusted_operations_blocked_cache!

null_analyzer = ActiveStorageValidations::Analyzer::NullAnalyzer.new("attachable", timeout: 5)
_null_meta = null_analyzer.metadata
_supported = ActiveStorageValidations::Analyzer::ImageAnalyzer.supported_analyzers
ActiveStorageValidations::Analyzer::ImageAnalyzer.reset_supported_analyzers_cache!

img_info = ActiveStorageValidations::Analyzer::ImageAnalyzer::ImageMagick::ImageInfo.new(
  width: 100,
  height: 200,
  orientation: "Top-left"
)
_info_valid = img_info.valid?

cmd_res = ActiveStorageValidations::ASVCommandable::CommandResult.new(
  stdout: "ok",
  stderr: "",
  timed_out: false
)
_cmd_ok = cmd_res.success?

class SampleMatcherSpec
  include ActiveStorageValidations::Matchers
end

spec = SampleMatcherSpec.new
_m1 = spec.validate_attached_of(:avatar).on(:create).except_on(:update).with_message("required")
_m2 = spec.validate_size_of(:avatar).less_than(1024).greater_than(10).between(10..1024).allow_blank
_m3 = spec.validate_total_size_of(:files).less_than_or_equal_to(4096).greater_than_or_equal_to(100)
_m4 = spec.validate_content_type_of(:avatar).allowing("image/png", :jpeg).rejecting("text/plain").spoofing_protection(:file).timeout(5)
_m5 = spec.validate_dimensions_of(:avatar).width(100).height(200).width_min(50).width_max(500).width_between(50..500).height_min(50).height_max(500).height_between(50..500)
_m6 = spec.validate_aspect_ratio_of(:avatar).allowing(:square, :portrait).rejecting(:landscape)
_m7 = spec.validate_limits_of(:files).min(1).max(5)
_m8 = spec.validate_duration_of(:video).less_than(60).timeout(10)
_m9 = spec.validate_pages_of(:document).equal_to(5).timeout(10)
_m10 = spec.validate_processable_file_of(:avatar).timeout(5)
_m11 = spec.validate_with_audio_of(:video).without_audio.timeout(5)

_desc = _m1.description
_fail = _m1.failure_message
_neg_fail = _m1.failure_message_when_negated
_matched = _m1.matches?(Object.new)
