class SessionsController < ApplicationController
  
    # for the page itself
  def new

  end

  # function to be carried out when logging in
  def create
    user = User.find_by(email: params[:session][:email].to_s.downcase) # find the user instance with their email as a parameter

    # if user exists and their password is correct
    if user && user.authenticate(params[:session][:password])
      reset_session # prevent session fixation
      session[:user_id] = user.id
      flash[:success] = 'You have successfully logged in'
      # redirect user to their profile page
      redirect_to user_path(user)
    else
      flash.now[:danger] = 'Invalid Credentials'
      render 'new', status: :unprocessable_entity
    end
  end

  # function to remove user from profile and end their session
  def destroy
    reset_session
    flash[:success] = 'You have successfully logged out'
    redirect_to root_path, status: :see_other
  end
end