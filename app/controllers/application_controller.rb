class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Prevent CSRF attacks by raising an exception.
  protect_from_forgery with: :exception

  helper_method :current_user, :logged_in?

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    !!current_user
  end

  def require_user
    return if logged_in?

    flash[:danger] = "You must be logged in to perform that action"
    redirect_to root_path
  end

  # Must run after require_user (or be combined with it): admins only
  def require_admin
    return if logged_in? && current_user.admin?

    flash[:danger] = "Only admins can perform that action"
    redirect_to root_path
  end
end
