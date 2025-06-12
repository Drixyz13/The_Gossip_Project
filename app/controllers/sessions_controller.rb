class SessionsController < ApplicationController
  def new
  end

  def create
   @user = User.find_by(email: params[:email])
if @user && @user.authenticate(params[:password])
    session[:user_id] = @user_id
    redirect_to root_path, notice: "Connexion réussie 👌, bienvenue #{user.first_name}"
   else
    flash.now[:alert] ="Email ou mot de passe incorrect 😵"
    render :new, status: :unprocessable_entity
  end
end


  def destroy
  session.delete(:user_id)
  flash[:success] = "Tu as été déconnecté avec succès"
  redirect_to root_path
end
end
