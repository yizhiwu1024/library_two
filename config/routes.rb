Rails.application.routes.draw do
  devise_for :users, skip: [:sessions, :registrations]

  get "up" => "rails/health#show", as: :rails_health_check

  root "books#index"

  get "sign_up", to: "users#new"
  get "log_in", to: "sessions#new"
  delete "log_out", to: "sessions#destroy"

  resources :users, only: [:create, :show, :edit, :update]
  resources :sessions, only: [:create]
  get "subscriptions/new", to: "subscriptions#new", as: :new_subscription
  post "subscriptions", to: "subscriptions#create", as: :subscriptions

  resources :books, only: [:index, :show] do
    resources :borrowings, only: [:create]
  end

  resources :borrowings, only: [:index] do
    member do
      patch :renew
      patch :return_book
    end
  end

  namespace :api do
    namespace :v1 do
      post "auth/sign_up", to: "registrations#create"
      post "auth/sign_in", to: "sessions#create"
      delete "auth/sign_out", to: "sessions#destroy"

      resources :books, only: [:index, :show] do
        resources :borrowings, only: [:create]
      end

      resources :borrowings, only: [:index] do
        member do
          patch :renew
          patch :return_book
        end
      end

      post "subscriptions", to: "subscriptions#create"
    end
  end

  namespace :admin do
    root "dashboard#index"
    resources :books
    resources :categories
    resources :users, only: [:index, :show, :edit, :update]
    resources :borrowings, only: [:index, :update]
  end
end
