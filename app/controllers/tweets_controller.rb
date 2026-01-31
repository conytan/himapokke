class TweetsController < ApplicationController
    before_action :authenticate_user!, only: [:new, :create]
    def index
        if params[:new].present? #URLにnewって入ってたら新しい順番に並び替える
        @tweets = Tweet.sort_new.first(5)
    elsif params[:old].present? #URLにoldって入ってたら古い順番に並び替える
        @tweets = Tweet.sort_old
    elsif params[:good].present? #URLにgoodって入ってたらいいねの多い順番に並び替える
        @tweets = Tweet.includes(:liked_users).sort {|a,b| b.liked_users.size <=> a.liked_users.size}
  
    else
        @tweets = Tweet.all #URLに何も入ってない通常のindexページのリンクだったら普通に表示
    end

        if params[:tag_ids]
          @tweets = []
          params[:tag_ids].each do |key, value|
            if value == "1"
              tag_tweets = Tag.find_by(name: key).tweets
              @tweets = @tweets.empty? ? tag_tweets : @tweets & tag_tweets
            end
          end
        end

        if params[:tag]
          Tag.create(name: params[:tag])
        end

  end
    def new
      @Tweet = Tweet.new
    end

  def show
    @tweet = Tweet.find(params[:id])
    @comments = @tweet.comments
    @comment = Comment.new
    goukei_energy = @comments.all.sum(:energy)
    @average_energy = (goukei_energy.to_f / @comments.count).round(1) if @comments.count > 0
    goukei_satisfaction = @comments.all.sum(:satisfaction)
    @average_satisfaction = (goukei_satisfaction.to_f / @comments.count).round(1) if @comments.count > 0
    goukei_cost = @comments.all.sum(:cost)
    @average_cost = (goukei_cost.to_f / @comments.count).round(1) if @comments.count > 0
    goukei_sougouhyouka = @comments.all.sum(:sougouhyouka)
    @average_sougouhyouka = (goukei_sougouhyouka.to_f / @comments.count).round(1) if @comments.count > 0
  end

  def create
    tweet = Tweet.new(tweet_params)
     tweet.user_id = current_user.id
    if tweet.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to :action => "show", :id => tweet.id
    else
      redirect_to :action => "new"
    end
  end

  def top
    @tweets = Tweet.all

        if params[:tag_ids]
          @tweets = []
          params[:tag_ids].each do |key, value|
            if value == "1"
              tag_tweets = Tag.find_by(name: key).tweets
              @tweets = @tweets.empty? ? tag_tweets : @tweets & tag_tweets
            end
          end
        end

        if params[:tag]
          Tag.create(name: params[:tag])
        end
    
  end


  private
  def tweet_params
    params.require(:tweet).permit(:daimei, :shousai, :image, :start_time, tag_ids: [])
  end
end
