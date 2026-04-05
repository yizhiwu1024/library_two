class SessionsController < ApplicationController
  def new; end

  def create
    user = User.find_by(email: params[:email].to_s.downcase.strip)

    if user&.active? && user.respond_to?(:valid_password?) && user.valid_password?(params[:password])
      sign_in(user)
      redirect_to root_path, notice: "Welcome back, #{user.name}."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    sign_out(current_user) if logged_in?
    reset_session
    redirect_to log_in_path, notice: "Logged out successfully."
  end
end

