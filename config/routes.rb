Rails.application.routes.draw do
  devise_for :users

  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end
  resources :quizzes
  resources :scooters

  root 'tweets#index'
end