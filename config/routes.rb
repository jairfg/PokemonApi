Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  #

  namespace :api do
    namespace :v1 do # app/controllers/api/v1/
      resources :pokemon, only: [ :index, :show ], controller: "pokemon_api"
      resources :favorite_pokemons, except: [ :new, :edit ] do # /api/v1/favorite_pokemons
        resources :reviews, only: [ :index, :create ] # api/v1/favorite_pokemons/:favorite_pokemon_id/reviews
      end

      resources :reviews, only: [ :show, :update, :destroy ] # /api/v1/reviews/:id

      get "stats", to: "stats#index" # /api/v1/stats
    end
  end
end
