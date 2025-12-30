Rails.application.routes.draw do
  root 'pages#home'
  
  get 'about', to: 'users#about'
  
  get 'register', to: 'users#new'
  post 'register', to: 'users#create'
  
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  resources :users, only: [:index]
end