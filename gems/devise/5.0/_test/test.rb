require "devise"
require "active_record"
require "action_controller"
require "action_view"

class CustomConfirmationsController < Devise::ConfirmationsController
end

class CustomOmniauthCallbacksController < Devise::OmniauthCallbacksController
end

class CustomPasswordsController < Devise::PasswordsController
end

class CustomRegistrationsController < Devise::RegistrationsController
end

class CustomSessionsController < Devise::SessionsController
end

class CustomUnlocksController < Devise::UnlocksController
end

class User < ActiveRecord::Base
  devise :database_authenticatable, :omniauthable, :confirmable,
         :recoverable, :registerable, :rememberable,
         :trackable, :timeoutable, :validatable, :lockable,
         authentication_keys: [:email]
end

class ApplicationController < ActionController::Base
  devise_group :blogger, contains: [:user, :admin]

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username])
    devise_parameter_sanitizer.permit(:account_update, except: [:password])
    devise_parameter_sanitizer.permit(:sign_in) do |user_params|
      user_params.permit(:email, :password)
    end
    devise_parameter_sanitizer.sanitize(:sign_up)
  end

  def after_sign_in_path_for(resource)
    stored_location_for(resource) || super
  end

  def after_sign_out_path_for(resource_or_scope)
    return signed_in_root_path(resource_or_scope) if signed_in?(:admin)

    super
  end

  def create
    user = User.new
    allow_params_authentication!
    store_location_for(:user, "/dashboard")
    sign_in(user)
    sign_in(:user, user)
    sign_in(user, event: :authentication)
    bypass_sign_in(user, scope: :user)
    signed_in?
    signed_in?(:user)
    sign_in_and_redirect(user)
  end

  def destroy
    sign_out(:user)
    sign_out
    sign_out_all_scopes
    sign_out_and_redirect(:user)
  end

  def format_info
    devise_controller?
    is_navigational_format?
    is_flashing_format?
    request_format
  end

  def links
    new_session_path(:user)
    destroy_session_url(:user)
    edit_password_path(User.new)
    cancel_registration_path(:user)
    cancel_registration_url(:user, host: "example.com")
    new_confirmation_url(:user)
    unlock_path(:user, unlock_token: "token")
  end
end

class ApiController < ActionController::API
  def create
    sign_in(User.new, store: false)
    session_url(:user)
  end
end

class CustomView < ActionView::Base
  def sign_up_link
    new_registration_path(:user)
  end
end

Devise.setup do |config|
  config.mailer_sender = "please-change-me@example.com"
  config.case_insensitive_keys = [:email]
  config.password_length = 6..128
  config.timeout_in = 30.minutes
  config.sign_out_via = [:delete, :get]
  config.warden do |warden_config|
    warden_config.intercept_401 = false
  end
end

# @type var stretches: Integer
stretches = Devise.stretches
# @type var authentication_keys: Array[Symbol] | Hash[Symbol, bool]
authentication_keys = Devise.authentication_keys
# @type var remember_for: ActiveSupport::Duration
remember_for = Devise.remember_for
# @type var confirm_within: ActiveSupport::Duration?
confirm_within = Devise.confirm_within
# @type var token: String
token = Devise.friendly_token
# @type var same: bool
same = Devise.secure_compare(token, nil)
# @type var router_name: Symbol
router_name = Devise.available_router_name
# @type var providers: Array[Symbol]
providers = Devise.omniauth_providers
# @type var omniauth_config: Devise::OmniAuth::Config
omniauth_config = Devise.omniauth(:github, "APP_ID", "APP_SECRET", scope: "user")
# @type var strategy_name: Symbol | String
strategy_name = omniauth_config.strategy_name

# @type var mapping: Devise::Mapping?
mapping = Devise.mappings[:user]
if mapping
  # @type var scope_name: Symbol
  scope_name = mapping.name
  # @type var fullpath: String
  fullpath = mapping.fullpath
  # @type var modules: Array[Symbol]
  modules = mapping.modules
  # @type var confirmable: bool
  confirmable = mapping.confirmable?
end
# @type var found_scope: Symbol
found_scope = Devise::Mapping.find_scope!(User.new)

Rails.application.routes.draw do
  # @type var mapped: Array[Symbol]
  mapped = devise_for :users, controllers: { sessions: "users/sessions" }, path_names: { sign_in: "login" }
  devise_for :admins, skip: :registrations, class_name: "Admin", sign_out_via: [:delete, :get]

  devise_scope :user do
    get "sign_in", to: "devise/sessions#new"
  end
  as :user do
    get "login", to: "devise/sessions#new"
  end
  authenticate :admin, ->(_admin) { true } do
    get "admin", to: "admin#index"
  end
  authenticated :user do
    get "dashboard", to: "dashboard#show"
  end
  unauthenticated do
    get "join", to: "home#join"
  end
end

user = User.new
user.password = "password"
# @type var valid: bool
valid = user.valid_password?("password")
# @type var active: bool?
active = user.active_for_authentication?
# @type var message: Symbol
message = user.inactive_message
# @type var confirmed: bool
confirmed = user.confirmed?
user.confirm
user.skip_confirmation!
# @type var reset_token: String
reset_token = user.send_reset_password_instructions
# @type var locked: bool
locked = user.access_locked?
user.lock_access!(send_instructions: false)
# @type var unlocked: bool
unlocked = user.unlock_access!
# @type var updated: bool
updated = user.update_with_password(current_password: "password", password: "new password")
# @type var expires_at: ActiveSupport::TimeWithZone | Time
expires_at = user.remember_expires_at
# @type var timed_out: bool?
timed_out = user.timedout?(Time.now)
# @type var authenticated: bool
authenticated = user.valid_for_authentication?
# @type var block_result: bool
block_result = user.valid_for_authentication? { user.valid_password?("password") }

# @type var user_stretches: Integer
user_stretches = User.stretches
# @type var reset_password_within: ActiveSupport::Duration
reset_password_within = User.reset_password_within
User.send_reset_password_instructions(email: "user@example.com")
User.confirm_by_token("token")
User.find_for_authentication(email: "user@example.com")

# @type var generator: Devise::TokenGenerator
generator = Devise::TokenGenerator.new(ActiveSupport::KeyGenerator.new("secret"))
# @type var raw_and_digest: [String, String]
raw_and_digest = generator.generate(User, :reset_password_token)
# @type var digest: String | false
digest = generator.digest(User, :reset_password_token, raw_and_digest.first)

class SessionsHelperController < ActionController::Base
  def sign_in_user
    # @type var proxy: Warden::Proxy
    proxy = warden
    proxy.authenticate?(scope: :user)
  end
end

class UserIntegrationTest
  include Devise::Test::IntegrationHelpers

  def run_test
    sign_in User.new, scope: :user
    sign_out :user
  end
end
