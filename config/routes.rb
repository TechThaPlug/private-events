Rails.application.routes.draw do
  get "users/show"
  devise_for :users

  root "events#index"

  resources :users, only: [ :show ]

  resources :events, only: [ :index, :show, :new, :create ] do
    resources :event_attendees, only: [ :create ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
