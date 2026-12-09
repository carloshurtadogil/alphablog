require "test_helper"

class PaginationTest < ActionDispatch::IntegrationTest
  test "articles index paginates with Bootstrap 5 markup" do
    author = create_user(username: "author")
    7.times { |i| Article.create!(title: "Article #{i}", description: "Body of article number #{i}", user: author) }

    get articles_path
    assert_response :success
    assert_select "nav ul.pagination li.page-item.active span.page-link", text: "1"
    assert_select "ul.pagination a.page-link[href=?]", articles_path(page: 2)
    assert_select ".card", count: 5

    get articles_path(page: 2)
    assert_select ".card", count: 2
  end
end
