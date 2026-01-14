Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    post "login", to: "auth#login"

    resources :orders, only: [:create, :index]
    resources :customers, only: [:create, :index, :show, :update, :destroy]
    resources :products

  end
end
