class CommentsController < ApplicationController
  def create
    @comment = Comment.new(
      content: params[:comment]["content"],
      gossip_id: params[:gossip_id],
      user_id: User.first.id
    )

    if @comment.save
      redirect_to gossip_path(@comment.gossip), notice: "Commentaire ajouté"
    else
      redirect_to gossip_path(@comment.gossip), alert: "Erreur : commentaire non enregistré"
    end
  end
end
