Rails.application.routes.draw do
  resources :collections do
    resources :books
  end
  root "collections#index"
end
