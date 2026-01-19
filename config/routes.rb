Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    # Autenticación
    post "login", to: "auth#login"

    # Clientes
    resources :customers, only: [:index, :show, :create, :update, :destroy]

    # Productos / Carta
    resources :products

    # Pedidos
    resources :orders, only: [:index, :create] do
      collection do
        get :kitchen   # Panel de cocina (pedidos activos)
      end

      member do
        patch :update_status   # Cambiar estado del pedido
      end
    end
  end
end
