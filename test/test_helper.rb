ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

class ActiveSupport::TestCase
  # Run tests in parallel with specified workers
  parallelize(workers: :number_of_processors)

  # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
  fixtures :all

  DEFAULT_PASSWORD = "password123".freeze

  def create_user(username:, admin: false)
    User.create!(username: username, email: "#{username}@example.com",
                 password: DEFAULT_PASSWORD, admin: admin)
  end
end

class ActionDispatch::IntegrationTest
  def log_in_as(user, password: ActiveSupport::TestCase::DEFAULT_PASSWORD)
    post login_path, params: { session: { email: user.email, password: password } }
  end
end
