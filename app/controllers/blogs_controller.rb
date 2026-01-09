class BlogsController < ApplicationController
  before_action :require_login
  before_action :set_blog, only: [:edit, :update, :destroy]
  before_action :authorize_blog!, only: [:edit, :update, :destroy]


  def index
    @blogs = current_user.organization.blogs.order(created_at: :desc)
  end

  def new
    @blog = Blog.new
  end

  def create
    @blog = current_user.blogs.build(blog_params)
    @blog.organization = current_user.organization

    if @blog.save
      redirect_to blogs_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    unless @blog.editable?
      redirect_to blogs_path, alert: "Editing not allowed"
    end
  end

  def update
    unless @blog.editable?
      redirect_to blogs_path, alert: "Editing not allowed" and return
    end

    if @blog.update(blog_params)
      redirect_to blogs_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    unless @blog.deletable?
      redirect_to blogs_path, alert: "Deletion not allowed" and return
    end

    @blog.destroy
    redirect_to blogs_path
  end

  private

  def set_blog
    @blog = Blog.find(params[:id])
  end

  def authorize_blog!
    if @blog.organization_id != current_user.organization_id
      redirect_to blogs_path, alert: "Access denied"
    end
  end

  def blog_params
    params.require(:blog).permit(:title, :body)
  end
end
