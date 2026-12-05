require "banken"

class BankenTestPostsLoyalty
  def initialize(user, record = nil)
    @user = user
    @record = record
  end

  def user = @user
  def record = @record

  def index?
    true
  end

  def update?
    !@user.nil?
  end

  def permitted_attributes
    [:title, :body]
  end
end

class BankenTestController
  include Banken::Authorization

  def initialize(user, controller_path, action_name)
    @current_user = user
    @controller_path = controller_path
    @action_name = action_name
  end

  def current_user = @current_user
  def controller_path = @controller_path
  def action_name = @action_name
end

class BankenLegacyController
  include Banken

  def initialize(user, controller_path, action_name)
    @current_user = user
    @controller_path = controller_path
    @action_name = action_name
  end

  def current_user = @current_user
  def controller_path = @controller_path
  def action_name = @action_name
end

_version = Banken::VERSION #: String
_deprecator = Banken.deprecator #: ActiveSupport::Deprecation
_hidden = Banken::Authorization::HIDDEN_ACTIONS #: Array[String]
_suffix = Banken::LoyaltyFinder::SUFFIX #: String

finder = Banken::LoyaltyFinder.new("banken_test_posts")
_cname = finder.controller_name #: String
_found = finder.loyalty #: Class?
_found_bang = finder.loyalty! #: Class

missing_finder = Banken::LoyaltyFinder.new(:nonexistent_controller)
_missing = missing_finder.loyalty #: Class?

_loyalty_instance = Banken.loyalty!("banken_test_posts", Object.new, nil)
_loyalty_sym = Banken.loyalty!(:banken_test_posts, Object.new)

controller = BankenTestController.new(Object.new, "banken_test_posts", "update")
_before = controller.banken_authorization_performed? #: bool
_authorized = controller.authorize!(Object.new) #: true
_after = controller.banken_authorization_performed? #: bool
_verified = controller.verify_authorized #: nil
_l1 = controller.loyalty
_l2 = controller.loyalty(Object.new, :banken_test_posts)
_user = controller.banken_user

legacy = BankenLegacyController.new(Object.new, "banken_test_posts", "index")
_skipped = legacy.skip_authorization #: true
_verified_legacy = legacy.verify_authorized #: nil

err_msg = Banken::NotAuthorizedError.new("must be logged in")
_err_c1 = err_msg.controller #: (String | Symbol)?
_err_q1 = err_msg.query #: (String | Symbol)?

err_opts = Banken::NotAuthorizedError.new(controller: "banken_test_posts", query: "update?", loyalty: _loyalty_instance)
_err_c2 = err_opts.controller #: (String | Symbol)?
_err_q2 = err_opts.query #: (String | Symbol)?
_err_l2 = err_opts.loyalty

err_hash = Banken::NotAuthorizedError.new({ controller: :posts, query: "show?", message: "denied" })
_err_c3 = err_hash.controller #: (String | Symbol)?
