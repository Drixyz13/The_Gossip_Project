class WelcomeController < ApplicationController
  def show
    @first_name = params[:name]
  end
  def index
  end
end
