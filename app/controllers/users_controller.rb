class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
  end

  def new
    @user = User.new
  end

  def create
@user = User.new(user_params)
if @user.save
     session[:user_id] = @user.id  # connexion automatique
    redirect_to root_path, notice: "Inscription réussie, bienvenue #{@user.first_name} !"
 else
    render :new, status: :unprocessable_entity
  end
end

private

def user_params
  params.require(:user).permit(:email, :password, :password_confirmation, :city_id)
end

end