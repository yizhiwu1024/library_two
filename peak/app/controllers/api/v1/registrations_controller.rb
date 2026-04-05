module Api
  module V1
    class RegistrationsController < BaseController
      def create
        user = User.new(sign_up_params)
        user.role = :member
        user.status = :active

        if user.save
          sign_in(user)
          render json: {
            message: "Account created successfully.",
            user: serialize_user(user)
          }, status: :created
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def sign_up_params
        params.require(:user).permit(:name, :email, :password, :password_confirmation)
      end
    end
  end
end

