require "enumerize"

class User
  extend Enumerize

  enumerize :role, in: %i[user admin], default: :user
end

attr = Enumerize::Attribute.new(User, :role, in: %i[user admin])
attr.value?(:user)
attr.arguments
attr.find_value(:admin)
attr.options
