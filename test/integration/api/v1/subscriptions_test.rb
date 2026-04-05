require "test_helper"

class Api::V1::SubscriptionsTest < ActionDispatch::IntegrationTest
  test "creates subscription and sends confirmation mail" do
	assert_difference "Subscription.count", 1 do
	  assert_emails 1 do
		post "/api/v1/subscriptions", params: { subscription: { email: "sub@example.com" } }
	  end
	end

	assert_response :created
  end
end

