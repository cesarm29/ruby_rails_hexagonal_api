Rails.application.routes.draw do
  # API Routes - v1
  namespace :api do
    namespace :v1 do
      resources :users, only: [:create, :show]
      post "users/login", to: "users#login"
    end
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
