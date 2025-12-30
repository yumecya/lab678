class UsersController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]
  
  def new
    @user = User.new
    
    # Все роли доступны при регистрации
    @available_roles = User.roles.keys.map do |role|
      [role.humanize, role]
    end
  end
  
  def create
    @user = User.new(user_params)
    
    if @user.save
      # Автоматически входим после регистрации
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Регистрация успешна! Вы вошли как #{@user.role}."
    else
      @available_roles = User.roles.keys.map do |role|
        [role.humanize, role]
      end
      render :new
    end
  end
  
  def about
    case current_user.role
    when 'user'
      @users = [current_user]
    when 'superuser'
      @users = User.where(role: :user)
    when 'admin'
      @users = User.all
    end
  end
  
  def index
    require_admin
    @users = User.all
  end
  
  private
  
  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end
end