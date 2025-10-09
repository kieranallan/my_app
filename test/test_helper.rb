ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'
require 'rails/test_help'

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)
  end
end

module SignInHelpers
  def sign_in_as(user, password: 'password')
    post(session_path, params: { email_address: user.email_address, password: })
  end
end

class ActionDispatch::IntegrationTest
  include SignInHelpers
end
