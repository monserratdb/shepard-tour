Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  namespace :api, defaults: { format: :json } do
    get 'user', to: 'users#show'
    patch 'user', to: 'users#update'
    get 'tours', to: 'tours#index'
    post 'tours/complete', to: 'tours#complete_step'
    post 'tours/reset', to: 'tours#reset'
  end

  # Respond to OPTIONS preflight requests for any path
  match '*path', to: 'application#cors_preflight_check', via: :options
end
