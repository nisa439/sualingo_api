Rails.application.routes.draw do
  resources :users, only: [:create, :show] do
    post "add_badge/:badge_id", to: "users#add_badge"
  end

  post "/login", to: "sessions#create"

  resources :progresses, only: [:create, :update]
  resources :courses
  resources :lessons
  resources :badges
end





