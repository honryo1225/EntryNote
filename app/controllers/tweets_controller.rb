class TweetsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @tags = Tag.all

    # 🔍 まず全件取得
    @tweet = Tweet.all

    # 🔍 企業名検索
    if params[:search].present?
      @tweet = @tweet.where("kigyoumei LIKE ?", "%#{params[:search]}%")
    end

    # 🏷 タグ検索（複数チェック対応・正しい書き方）
    if params[:tag_ids].present?
      @tweet = @tweet.joins(:tags)
                     .where(tags: { id: params[:tag_ids] })
                     .distinct
    end

    # ⭐ ランキング（いいね数）
    @rank_tweets = @tweet
                     .sort_by { |t| t.likes.count }
                     .reverse
                     .take(5)
  end

  def new
    @tweet = Tweet.new
  end

  def create
    tweet = Tweet.new(tweet_params)
    tweet.user = current_user

    if tweet.save
      redirect_to tweets_path
    else
      render :new
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to tweets_path
  end

  def show
    @tweet = Tweet.find(params[:id])
    @comments = @tweet.comments
    @comment = Comment.new
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to tweet_path(tweet)
    else
      render :edit
    end
  end

  def rogin
    render layout: nil
  end

  private

  def tweet_params
    params.require(:tweet).permit(:kigyoumei, :start_time, :mypage_url, :image, tag_ids: [])
  end
end
