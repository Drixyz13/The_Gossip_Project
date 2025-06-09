Rails.application.routes.draw do
  get "comments/create"
  get "gossips/index"
  get "gossips/show"
  get "user/show"
  # Routes simples vers les pages
  get "team", to: "static_pages#team"
  get "contact", to: "static_pages#contact"

  # Route dynamique avec params
  
  get 'users/:id', to: 'users#show', as: 'user'


  # Santé du système
  get "up" => "rails/health#show", as: :rails_health_check

  root 'gossips#index'

  resources :comments, only: [:create]

  resources :gossips, only: [:index, :show]
 # ➡️ Cela génère automatiquement :

#GET /gossips/:id → gossips#show

#Et te donne le helper gossip_path(gossip)


end
