Rails.application.routes.draw do

   resources :restaurants do
    resources :reviews, only: [:new, :create] # GET /restaurants/:id/reviews/new, POST /restaurants/:restaurant_id/reviews
    # resources :reviews, except: [:index]
   end
end
