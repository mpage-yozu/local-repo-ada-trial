Rails.application.routes.draw do
  root "rooms#index"
  resources :rooms, only: %i[index show]
  resources :people, only: :index
end
