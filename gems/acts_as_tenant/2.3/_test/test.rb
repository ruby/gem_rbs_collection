require "acts_as_tenant"
require "active_record"
require "action_controller"
require "action_view"
require "active_job"

ActsAsTenant.configure do |config|
  config.require_tenant = true
  config.require_tenant = -> { true }
  config.require_tenant = ->(relation) { relation ? true : false }
  config.pkey = :uuid
  config.job_scope = -> { Account.all }
  config.job_scope = ->(relation) { relation }
  config.tenant_change_hook = ->(tenant) { tenant }
end

ActsAsTenant.configuration.require_tenant
ActsAsTenant.configuration.pkey
ActsAsTenant.configuration.job_scope
ActsAsTenant.configuration.tenant_change_hook

ActsAsTenant.current_tenant = nil
ActsAsTenant.current_tenant
ActsAsTenant.test_tenant = nil
ActsAsTenant.test_tenant
ActsAsTenant.default_tenant = nil
ActsAsTenant.default_tenant
ActsAsTenant.unscoped = true
ActsAsTenant.unscoped
ActsAsTenant.unscoped?
ActsAsTenant.mutable_tenant!(true)
ActsAsTenant.mutable_tenant?
ActsAsTenant.should_require_tenant?
ActsAsTenant.should_require_tenant?(nil)
ActsAsTenant.fkey
ActsAsTenant.pkey
ActsAsTenant.polymorphic_type
ActsAsTenant.tenant_klass
ActsAsTenant.models_with_global_records

ActsAsTenant.with_tenant(nil) { 42 }
ActsAsTenant.without_tenant { "ok" }
ActsAsTenant.with_mutable_tenant { true }

class Account < ActiveRecord::Base
end

class Project < ActiveRecord::Base
  acts_as_tenant :account
  acts_as_tenant :account, -> { Account.all }, foreign_key: :account_id, primary_key: :id, optional: true, has_global_records: true
  acts_as_tenant :organization, polymorphic: true, counter_cache: true, touch: true
  validates_uniqueness_to_tenant :name
  validates_uniqueness_to_tenant :name, :slug, scope: :category_id, case_sensitive: false

  def self.tenant_validation_scope(relation)
    relation
  end

  def validate_tenant_association?(reflection)
    true
  end
end

Project.scoped_by_tenant?
Project.acts_as_tenant_foreign_key
Project.new.tenant_modified?

class SubdomainController < ActionController::Base
  set_current_tenant_by_subdomain :account, :subdomain
  set_current_tenant_by_subdomain :account, :subdomain, subdomain_lookup: :first
end

class DomainController < ActionController::Base
  set_current_tenant_by_subdomain_or_domain :account, :subdomain, :domain
  set_current_tenant_by_subdomain_or_domain :account, :subdomain, :domain, subdomain_lookup: :first
end

class FilterController < ActionController::Base
  set_current_tenant_through_filter

  def assign_tenant(account)
    set_current_tenant(account)
    current_tenant
  end
end

class ApiController < ActionController::API
  set_current_tenant_through_filter

  def assign_tenant(account)
    set_current_tenant(account)
    current_tenant
  end
end

class TenantJob < ActiveJob::Base
  discard_on ActsAsTenant::Errors::TenantNotFound
end

middleware = ActsAsTenant::TestTenantMiddleware.new(->(_env) { [200, { "content-type" => "text/plain" }, ["ok"]] })
middleware.call({ "REQUEST_METHOD" => "GET" })

def check_errors
  raise ActsAsTenant::Errors::NoTenantSet
rescue ActsAsTenant::Error
  nil
end
