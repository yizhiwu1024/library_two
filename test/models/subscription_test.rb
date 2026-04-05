require "test_helper"

class SubscriptionTest < ActiveSupport::TestCase
  test "normalizes email" do
	sub = Subscription.create!(email: "  USER@Example.com  ")
	assert_equal "user@example.com", sub.email
  end
end

