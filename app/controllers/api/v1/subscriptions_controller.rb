module Api
  module V1
    class SubscriptionsController < BaseController
      def create
        subscription = Subscription.find_or_initialize_by(email: subscription_params[:email])
        subscription.status ||= :pending

        if subscription.save
          SubscriptionMailer.confirmation_email(subscription).deliver_now
          subscription.confirm!
          render json: { message: "Subscription confirmed. Please check your email." }, status: :created
        else
          render json: { errors: subscription.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def subscription_params
        params.require(:subscription).permit(:email)
      end
    end
  end
end

