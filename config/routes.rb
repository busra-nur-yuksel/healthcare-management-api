Rails.application.routes.draw do
  resources :appointments

  resources :doctors, only: [:index] do
    collection do
      get :available   # /doctors/available
    end
  end

  resources :patients, only: [:index]  # /patients

end
