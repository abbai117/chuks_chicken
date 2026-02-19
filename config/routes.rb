Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  post "/signup", to: "users#signup"
  post "/verify", to: "users#verify"
  
  get "/foods", to: "foods#index"
  post "/foods", to: "foods#create"

  post "/cart", to: "carts#add_item"
  get "/cart", to: "carts#show"
  delete "/cart/clear", to: "carts#clear"

  post "/orders", to: "orders#create"
  get "/orders/:id", to: "orders#show"



  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
