class UsersController < ApplicationController

  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :require_user, only: [:edit, :update, :destroy]

  # Only the account owner (or an admin) can edit/update an account
  before_action :require_same_user, only: [:edit, :update]

  # Only admins can delete users
  before_action :require_admin, only: [:destroy]

  # function for new users
  def new
    @user = User.new
  end

  # function for creating new users
  def create
    @user = User.new(user_params)

    if @user.save
      reset_session # prevent session fixation
      session[:user_id] = @user.id
      flash[:success] = "Welcome to AlphaBlog, #{@user.username}"
      redirect_to articles_path
    else
      # reload the page (will show the error messages)
      render 'new', status: :unprocessable_content
    end
  end

  # function for users to edit their information
  def edit
  end

  def update
    if @user.update(user_params)
      flash[:success] = "Your account was updated successfully"
      redirect_to articles_path
    else
      #reloard the page
      render 'edit', status: :unprocessable_content
    end
  end

  # function for certain users to destroy certain profiles, depending on rights
  def destroy
    @user.destroy
    flash[:danger] = "User and all associated articles have been deleted"
    redirect_to users_path, status: :see_other
  end


  # function to show user profile
  def show
    @user_articles = @user.articles.paginate(:page => params[:page], :per_page => 5)
  end

  # function to display all users
  def index
    @users = User.paginate(:page => params[:page], :per_page => 5)
  end

  private
  def user_params
    params.require(:user).permit(:username, :email, :password)
  end

  def set_user
    @user = User.find(params[:id])
  end

  # Ensures the user has proper access to their own account
  def require_same_user
    return if current_user == @user || current_user.admin?

    flash[:danger] = "You can only edit your own account"
    redirect_to root_path
  end
end