require 'application_system_test_case'

class SignInsTest < ApplicationSystemTestCase
  test 'signing in' do
    user = FactoryBot.create(:user)

    visit '/'

    fill_in('email_address', with: user.email_address)
    fill_in('password', with: user.password)

    click_button('Sign in')

    assert_text("Welcome, #{user.first_name}")
  end

  test 'failed sign in' do
    visit '/'

    fill_in('email_address', with: Faker::Internet.email)
    fill_in('password', with: 'invalid')

    click_button('Sign in')

    assert_text('Try another email address or password.')
  end
end
