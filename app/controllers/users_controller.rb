class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    org_name = params[:user][:organization].strip.downcase

    organization = Organization.find_or_create_by!(name: org_name)

    @user = User.new(user_params)
    @user.organization = organization

    if @user.save
      session[:user_id] = @user.id
      redirect_to blogs_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end
