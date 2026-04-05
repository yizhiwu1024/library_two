class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= begin
      super
    rescue NoMethodError
      User.find_by(id: session[:user_id])
    end
  end

  def sign_in(user)
    @current_user = user
    session[:user_id] = user.id
    super
  rescue NoMethodError
    session[:user_id] = user.id
  end

  def sign_out(*args)
    @current_user = nil
    super
  rescue NoMethodError
    reset_session
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    return if logged_in?

    redirect_to log_in_path, alert: "Please log in first."
  end

  def require_admin
    return if current_user&.admin?

    redirect_to root_path, alert: "Admin access only."
  end
end
