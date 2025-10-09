require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test 'factory creates a user' do
    assert_difference('User.count', 1) do
      FactoryBot.create(:user)
    end
  end

  test 'presence validations' do
    user = FactoryBot.build(:user, first_name: nil, email_address: nil, password: nil)

    user.validate

    assert(user.errors.added?(:first_name, :blank))
    assert(user.errors.added?(:email_address, :blank))
    assert(user.errors.added?(:password, :blank))
  end
end
