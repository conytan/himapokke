Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [:show] # ユーザーマイページへのルーティング
 
  # Defines the root path route ("/")
  # root "posts#index"
  resources :tweets do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
  end
  root 'tweets#index'

  get 'tweets_new' => 'tweets#new'
  get 'tweets_top' => 'tweets#top', as: :tweets_top
  get 'tweets_commnets' => 'tweets#comments'
  get 'users_show' => 'users#show'
  get 'tweets_new' => 'tweets#new'


end
