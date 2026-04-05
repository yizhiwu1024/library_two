Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  devise_for :users, skip: [:sessions, :registrations]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  root "books#index"

  get "sign_up", to: "users#new"
  get "log_in", to: "sessions#new"
  delete "log_out", to: "sessions#destroy"

  resources :users, only: [:create, :show, :edit, :update]
  resources :sessions, only: [:create]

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
      post "sign_up", to: "registrations#create"
      post "sign_in", to: "sessions#create"
      delete "sign_out", to: "sessions#destroy"

      resources :books, only: [:index, :show] do
        resources :borrowings, only: [:create]
      end

      resources :borrowings, only: [:index] do
        member do
          patch :renew
          patch :return_book
        end
      end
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
