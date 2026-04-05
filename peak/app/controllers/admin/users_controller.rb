module Admin
  class UsersController < BaseController
    before_action :set_user, only: [:show, :edit, :update]

    def index
      @users = User.includes(:borrowings).order(:name)
    end

    def show
      @borrowings = @user.borrowings.includes(:book).order(created_at: :desc)
    end

    def edit; end

    def update
      if @user.update(admin_user_params)
        redirect_to admin_user_path(@user), notice: "User updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def admin_user_params
      params.require(:user).permit(:name, :email, :status, :role)
    end
  end
end

