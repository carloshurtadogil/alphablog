require 'test_helper'

class CategoriesControllerTest < ActionDispatch::IntegrationTest
  def setup
    @category = Category.create(name: "sports")
    log_in_as(create_user(username: "admin_user", admin: true))
  end

  test "should get categories index" do 
    get categories_path
    assert_response :success # test was able to get index
  end

  test "should get new" do
    get new_category_path
    assert_response :success
  end

  test "should get show" do
    get category_path(@category) # equivalent to category/params[:id]
    assert_response :success
  end
end