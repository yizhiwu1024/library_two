class SubscriptionMailer < ApplicationMailer
  def confirmation_email(subscription)
    @subscription = subscription
    mail(to: @subscription.email, subject: "Subscription Confirmed")
  end
end

