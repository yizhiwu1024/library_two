module Admin
  class UsersController < BaseController
    before_action :set_user, only: [:show, :edit, :update]

    def index
      @users = User.order("email ASC")
    end

    def show
      @borrowings = @user.borrowings.includes(:book).order(created_at: :desc)
    end

    def edit
      @user.build_user_profile unless @user.user_profile
    end

    def update
      if @user.update(user_params)
        redirect_to admin_user_path(@user), notice: "User updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:name, :email, :role, :status, user_profile_attributes: [:id, :phone, :address])
    end
  end
end

