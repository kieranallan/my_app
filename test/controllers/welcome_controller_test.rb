require 'test_helper'

class WelcomeControllerTest < ActionDispatch::IntegrationTest
  test '#index' do
    user = FactoryBot.create(:user)
    sign_in_as(user)

    get('/')

    assert_response :success
    assert_select('h1', "Welcome, #{user.first_name}")
  end
end
