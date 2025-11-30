Rails.application.routes.draw do
  devise_for :users, controllers: {registrations: 'users/registrations'}

  
  resources :users, only: [:show] 
  get 'tweets/about' => 'about_tweet'
  get 'tweets/rogin' => 'rogin_tweet'
  
  resources :tweets do
  resources :likes, only: [:create, :destroy]
  resources :comments, only: [:create, :destroy]
  
  end
  
  root "tweets#rogin"
end
