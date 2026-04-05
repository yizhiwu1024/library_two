require "test_helper"

class SubscriptionMailerTest < ActionMailer::TestCase
  test "confirmation_email" do
	subscription = Subscription.create!(email: "mailtest@example.com")
	email = SubscriptionMailer.confirmation_email(subscription)

	assert_equal ["mailtest@example.com"], email.to
	assert_equal "Subscription Confirmed", email.subject
	assert_match "subscribed successfully", email.body.encoded
  end
end

