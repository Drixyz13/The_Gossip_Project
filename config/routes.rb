Rails.application.routes.draw do
get "/login", to: "sessions#new", as: "login"
post "/login", to: "sessions#create"
delete "/logout", to: "sessions#destroy", as: "logout"
  # Page d'accueil
  root to: 'home#index'

  # Pages statiques
  get "team", to: "static_pages#team"
  get "contact", to: "static_pages#contact"

  # Pages de bienvenue
  get '/welcome', to: 'welcome#index'
  get '/personal_welcome/:name', to: 'welcome#show', as: 'personal_welcome'

  # Ressources RESTful
  
  resources :gossips
  resources :users, only: [:show, :new, :create]
  resources :comments, only: [:create]

  # Vérification de santé (monitoring)
  get "up", to: "rails/health#show", as: :rails_health_check
end