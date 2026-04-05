class SubscriptionsController < ApplicationController
  def new
    @subscription = Subscription.new
  end

  def create
    @subscription = Subscription.find_or_initialize_by(email: subscription_params[:email])
    @subscription.status ||= :pending

    if @subscription.save
      ::SubscriptionMailer.confirmation_email(@subscription).deliver_now
      @subscription.confirm!
      redirect_to new_subscription_path, notice: "Subscription confirmed. Please check your email."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def subscription_params
    params.require(:subscription).permit(:email)
  end
end

