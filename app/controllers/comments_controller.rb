class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    tweet = Tweet.find(params[:tweet_id])
    comment = tweet.comments.build(comment_params)
    comment.user_id = current_user.id

    if comment.save
      flash[:success] = "コメントしました"
    else
      flash[:alert] = "コメントできませんでした"
    end

    redirect_back(fallback_location: root_path)
  end


  def destroy
    @comment = Comment.find(params[:id])

    # コメント投稿者本人だけ許可
    if @comment.user_id == current_user.id
      @comment.destroy
      flash[:success] = "コメントを削除しました"
    else
      flash[:alert] = "削除権限がありません"
    end

    redirect_back(fallback_location: root_path)
  end


  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
