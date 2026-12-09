require "test_helper"

# Regression tests for the authorization holes fixed during the Rails 8 upgrade.
class AuthorizationTest < ActionDispatch::IntegrationTest
  def setup
    @alice = create_user(username: "alice")
    @bob   = create_user(username: "bob")
    @admin = create_user(username: "admin_user", admin: true)
    @article = Article.create!(title: "Alice post", description: "Written by alice for tests", user: @alice)
  end

  # --- Editing user accounts -------------------------------------------------

  test "anonymous visitor cannot edit or update a user" do
    get edit_user_path(@alice)
    assert_redirected_to root_path

    patch user_path(@alice), params: { user: { email: "hacked@example.com" } }
    assert_redirected_to root_path
    assert_equal "alice@example.com", @alice.reload.email
  end

  test "logged-in user cannot take over another user's account" do
    log_in_as(@bob)

    get edit_user_path(@alice)
    assert_redirected_to root_path

    patch user_path(@alice), params: { user: { email: "bob-owns-you@example.com", password: "newpass123" } }
    assert_redirected_to root_path
    @alice.reload
    assert_equal "alice@example.com", @alice.email
    assert @alice.authenticate(DEFAULT_PASSWORD), "password must be unchanged"
  end

  test "user can update their own account" do
    log_in_as(@alice)
    patch user_path(@alice), params: { user: { username: "alice2", email: "alice2@example.com" } }
    assert_redirected_to articles_path
    assert_equal "alice2@example.com", @alice.reload.email
  end

  test "admin can update another user's account" do
    log_in_as(@admin)
    patch user_path(@alice), params: { user: { username: "alice_renamed", email: "alice@example.com" } }
    assert_redirected_to articles_path
    assert_equal "alice_renamed", @alice.reload.username
  end

  test "users cannot grant themselves admin" do
    log_in_as(@alice)
    patch user_path(@alice), params: { user: { username: "alice", email: "alice@example.com", admin: true } }
    assert_not @alice.reload.admin?
  end

  # --- Deleting users ---------------------------------------------------------

  test "anonymous visitor cannot delete a user" do
    assert_no_difference [ "User.count", "Article.count" ] do
      delete user_path(@alice)
    end
    assert_redirected_to root_path
  end

  test "non-admin cannot delete a user" do
    log_in_as(@bob)
    assert_no_difference "User.count" do
      delete user_path(@alice)
    end
    assert_redirected_to root_path
  end

  test "admin can delete a user and their articles" do
    log_in_as(@admin)
    assert_difference "User.count", -1 do
      assert_difference "Article.count", -1 do
        delete user_path(@alice)
      end
    end
    assert_redirected_to users_path
  end

  # --- Categories -------------------------------------------------------------

  test "anonymous visitor cannot create a category" do
    get new_category_path
    assert_redirected_to root_path

    assert_no_difference "Category.count" do
      post categories_path, params: { category: { name: "spam" } }
    end
    assert_redirected_to root_path
  end

  test "non-admin cannot create a category" do
    log_in_as(@bob)
    assert_no_difference "Category.count" do
      post categories_path, params: { category: { name: "spam" } }
    end
    assert_redirected_to root_path
  end

  test "admin can create a category" do
    log_in_as(@admin)
    assert_difference "Category.count", 1 do
      post categories_path, params: { category: { name: "ruby" } }
    end
    assert_redirected_to categories_path
  end

  # --- Articles ---------------------------------------------------------------

  test "non-owner cannot edit or delete another user's article" do
    log_in_as(@bob)

    patch article_path(@article), params: { article: { title: "Defaced" } }
    assert_redirected_to root_path
    assert_equal "Alice post", @article.reload.title

    assert_no_difference "Article.count" do
      delete article_path(@article)
    end
    assert_redirected_to root_path
  end

  test "owner can delete their article" do
    log_in_as(@alice)
    assert_difference "Article.count", -1 do
      delete article_path(@article)
    end
    assert_redirected_to articles_path
  end

  test "anonymous visitor cannot create an article" do
    assert_no_difference "Article.count" do
      post articles_path, params: { article: { title: "Anon", description: "anonymous article body" } }
    end
    assert_redirected_to root_path
  end

  # --- Sessions ---------------------------------------------------------------

  test "login rotates the session and logout clears it" do
    get login_path
    log_in_as(@alice)
    assert_redirected_to user_path(@alice)
    assert_equal @alice.id, session[:user_id]

    delete logout_path
    assert_redirected_to root_path
    assert_nil session[:user_id]
  end

  test "failed login re-renders the form with 422" do
    log_in_as(@alice, password: "wrong")
    assert_response :unprocessable_content
    assert_nil session[:user_id]
  end
end
