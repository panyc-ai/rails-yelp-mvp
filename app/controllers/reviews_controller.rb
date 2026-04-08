class ReviewsController < ApplicationController
  def new # get the form GET /restaurants/:restaurant_id/reviews/new
    @restaurant = Restaurant.find(params[:restaurant_id])
    @review = Review.new
  end

  def create # POST /restaurants/:restaurant_id/reviews
    @restaurant = Restaurant.find(params[:restaurant_id])
    @review = Review.new(review_params)
    @review.restaurant = @restaurant # connecting the 2 models, thanks to the review belongs to restaurant relationship

    if @review.save # (@review.valid?)
      redirect_to restaurant_path(@restaurant)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private


  def review_params
    params.require(:review).permit(:rating, :content)
  end
end
