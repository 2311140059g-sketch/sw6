Rails.application.routes.draw do
  get "carts/show"
  get "top/main"
  root 'top#main'
  get 'top/main'

  resources :products
  resources :cartitems, only: [:new, :create, :destroy]
  resources :carts, only: [:show]
  resources :products, only: [:index, :new, :create, :destroy]

end
