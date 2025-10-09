require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test 'factory creates a user' do
    assert_difference('User.count', 1) do
      FactoryBot.create(:user)
    end
  end
end
