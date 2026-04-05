class UsersController < ApplicationController
  before_action :require_login, only: [:show, :edit, :update]
  before_action :set_user, only: [:show, :edit, :update]
  before_action :ensure_self_or_admin, only: [:show, :edit, :update]

  def new
    @user = User.new
    @user.build_user_profile
  end

  def create
    @user = User.new(user_params)
    @user.role ||= :member
    @user.status ||= :active

    if @user.save
      sign_in(@user)
      redirect_to @user, notice: "Account created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @borrowings = @user.borrowings.includes(:book).order(created_at: :desc)
  end

  def edit
    @user.build_user_profile unless @user.user_profile
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def ensure_self_or_admin
    return if current_user == @user || current_user&.admin?

    redirect_to root_path, alert: "You cannot access this profile."
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation,
                                 user_profile_attributes: [:id, :phone, :address])
  end
end

