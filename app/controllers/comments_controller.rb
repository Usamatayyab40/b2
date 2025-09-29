class CommentsController < ApplicationController
    http_basic_authenticate_with name: "usama", password: "12345", only: :destroy

    def create 
        @article = Article.find(params[:article_id])
        @comment = @article.comments.create(comment_params)
        redirect_to article_path(@article)
    end



    def Destroy
        @article = Article.find(params[:article_id])
        @article = @article.comments.find(params[:id])
        @comment.Destroy
        redirect_to article_path(@article), ststus: :see_other
    end
    



    private
    def comment_params
        params.require(:comment).permit(:commenter, :body, :status)
    end
    
end
