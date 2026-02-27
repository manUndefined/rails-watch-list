Rails.application.routes.draw do
  get "bookmarks/new"
  get "bookmarks/create"
  get "bookmarks/destroy"
    # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

    # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
    # Can be used by load balancers and uptime monitors to verify that the app is live.
    get "lists", to: "lists#index"
    get "lists/new", to: "lists#new"
    post "lists", to: "lists#create"
    get "lists/:id", to: "lists#show", as: :list
    get  "lists/:list_id/bookmarks/new", to: "bookmarks#new", as: :new_list_bookmark
    post "lists/:list_id/bookmarks",     to: "bookmarks#create", as: :list_bookmarks
    delete "bookmarks/:id",              to: "bookmarks#destroy", as: :bookmark
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
