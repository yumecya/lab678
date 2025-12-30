class ApplicationController < ActionController::Base
  before_action :require_login
  helper_method :current_user, :logged_in?
  
  private
  
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  
  def logged_in?
    current_user.present?
  end
  
  def require_login
    unless logged_in?
      redirect_to login_path, alert: 'Требуется авторизация'
    end
  end
  
  def require_admin
    unless current_user && current_user.role.to_i == 2 # admin = 2
      redirect_to root_path, alert: 'Недостаточно прав'
    end
  end
  
  def require_superuser
    unless current_user && (current_user.role.to_i == 1 || current_user.role.to_i == 2)
      redirect_to root_path, alert: 'Недостаточно прав'
    end
  end
end