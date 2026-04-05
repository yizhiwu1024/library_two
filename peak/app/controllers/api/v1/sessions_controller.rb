module Api
  module V1
    class SessionsController < BaseController
      def create
        user = User.find_by(email: params[:email].to_s.downcase.strip)

        if user&.active? && user.respond_to?(:valid_password?) && user.valid_password?(params[:password])
          sign_in(user)
          render json: {
            message: "Logged in successfully.",
            user: serialize_user(user)
          }, status: :ok
        else
          render json: { error: "Invalid email or password." }, status: :unauthorized
        end
      end

      def destroy
        if current_user.present?
          sign_out(current_user)
          reset_session
          render json: { message: "Logged out successfully." }, status: :ok
        else
          render json: { error: "No active session." }, status: :unauthorized
        end
      end
    end
  end
end


