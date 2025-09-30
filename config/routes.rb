Rails.application.routes.draw do
  get 'cart/show'
  get 'cart/add_item'
  get 'cart/remove_item'
  get 'cart/update_item'
  devise_for :users
  resources :users
  resources :order_items
  resources :orders
  resources :products
  get 'account', to: 'users#account', as: 'account'
  root "home#index"
end
