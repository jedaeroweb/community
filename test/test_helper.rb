ENV["RAILS_ENV"] ||= "test"

# 소셜 로그인 테스트가 개발자 환경의 실제 키에 의존하지 않도록 더미 값을 쓴다
%w[GITHUB_KEY GITHUB_SECRET FACEBOOK_APP_ID FACEBOOK_APP_SECRET GOOGLE_CLIENT_ID GOOGLE_CLIENT_SECRET].each { |key| ENV[key] = "test" }

require_relative "../config/environment"
require "rails/test_help"
require_relative "test_helpers/session_test_helper"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end
