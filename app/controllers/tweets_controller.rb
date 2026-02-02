class TweetsController < ApplicationController
  def index
        tweets = Tweet
              .by_user_id(search_params[:user_id])

     if tweets 
             render json: tweets
     else 
          render json: Tweet.all

     end         
  end

  
  def search_params
    params.permit(:user_id)
  end
end
