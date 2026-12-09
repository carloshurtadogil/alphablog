class CategoriesController < ApplicationController
  before_action :set_category, only: [ :show ]
  # Only admins can create categories
  before_action :require_admin, except: [ :index, :show ]

  # function that carries out operations for the index page
  def index
    @categories = Category.paginate(page: params[:page], per_page: 5)
  end

  # function that carries out operations for the 'New Category' page
  def new
    @category = Category.new
  end

  # function that carries out operations for creating a new category
  def create
    @category = Category.new(category_params)

    if @category.save
      flash[:success] = "Category was created successfully"
      redirect_to categories_path
    else
      render "new", status: :unprocessable_content
    end
  end

  # function that carries out operations for displaying a category
  def show
  end

  private

  def set_category
    @category = Category.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name)
  end
end
