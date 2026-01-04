Rails.application.routes.draw do
  devise_for :users
  resources :obras do
    resources :andares
  end
  root "obras#index"
end
