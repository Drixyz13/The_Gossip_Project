class GossipsController < ApplicationController
  before_action :authenticate_user, only: [:new, :create, :edit, :update, :destroy]
  def index
    @gossips = Gossip.all
  end

  def show
    @gossip = Gossip.find(params[:id])
  end

  def new
    @gossip = Gossip.new
  end

def create
  @gossip = Gossip.new(gossip_params)
  @gossip.user = current_user

  if @gossip.save
    flash[:notice] = "Potin bien enregistré"
    redirect_to gossips_path
  else
    flash.now[:alert] = "Erreur: impossible d'enregistrer le potin 😢"
    render :new
  end
end
  def edit
    @gossip = Gossip.find(params[:id])
  end
def update
  @gossip = Gossip.find(params[:id])
  if @gossip.user == current_user
    if @gossip.update(gossip_params)
      if params[:tag_ids].present?
        tag_ids = params[:tag_ids].reject(&:blank?)
        @gossip.tags = Tag.where(id: tag_ids)
      else
        @gossip.tags.clear
      end
      redirect_to @gossip, notice: 'Potin mis à jour avec succès !'
    else
      flash.now[:alert] = "Erreur : merci de corriger les champs."
      render :edit
    end
  else
    redirect_to gossips_path, alert: "Pas autorisé"
  end
end
def destroy
    @gossip = Gossip.find(params[:id])
    if @gossip.user == current_user

    @gossip.destroy
    redirect_to gossips_path, notice: 'Potin supprimé avec succès !'
   else
    redirect_to gossips_path, alert: "Pas autorisé"
  end
end
  private

def gossip_params
  params.require(:gossip).permit(:title, :content)
end
end