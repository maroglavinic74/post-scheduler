class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update]

  def index
    @posts = Post.published.order(published_at: :desc)
    @all_posts_count = Post.count
    @published_count = @posts.count
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    @post.published_at = Time.current if @post.published_at.blank?

    if @post.save
      redirect_to @post, notice: "Post was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    permitted = params.require(:post).permit(:title, :content, :published_at)
    if permitted[:published_at].present?
      begin
        permitted[:published_at] = Time.zone.parse(permitted[:published_at])
      rescue
        permitted[:published_at] = nil
      end
    end
    permitted
  end
end
