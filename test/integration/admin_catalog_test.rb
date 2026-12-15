require "test_helper"

class AdminCatalogTest < ActionDispatch::IntegrationTest
  test "guest is redirected to login from the admin panel" do
    get admin_root_path

    assert_redirected_to login_path
  end

  test "regular user cannot access the admin panel or create a catalog title" do
    log_in_as(users(:first_user))

    get admin_root_path
    assert_redirected_to root_path

    assert_no_difference("Title.count") do
      post admin_titles_path, params: { title: valid_title_params }
    end
    assert_redirected_to root_path
  end

  test "public registration cannot grant administrator privileges" do
    post users_path, params: {
      user: {
        username: "not_admin",
        email: "not_admin@example.com",
        password: "password123",
        password_confirmation: "password123",
        admin: true
      }
    }

    assert_redirected_to root_path
    assert_not User.find_by!(email: "not_admin@example.com").admin?
  end

  test "administrator can view the catalog management page" do
    log_in_as(users(:admin_user))

    get admin_root_path

    assert_response :success
    assert_select "h1", text: /Каталог фильмов и сериалов/
    assert_select "a[href=?]", new_admin_title_path, text: "Добавить запись"
  end

  test "administrator can add a series and it appears in the main catalog" do
    log_in_as(users(:admin_user))

    assert_difference("Title.count", 1) do
      post admin_titles_path, params: { title: valid_title_params.merge(kind: "Сериал", genre_ids: [genres(:fantasy).id]) }
    end

    title = Title.find_by!(name: "Новый сериал")
    assert_equal ["Фантастика"], title.genre_names
    assert_redirected_to admin_titles_path

    get root_path
    assert_response :success
    assert_select ".title-card h3", text: "Новый сериал"
  end

  test "administrator cannot add a game through the film and series form" do
    log_in_as(users(:admin_user))

    assert_no_difference("Title.count") do
      post admin_titles_path, params: { title: valid_title_params.merge(kind: "Игра") }
    end

    assert_response :unprocessable_content
    assert_select ".form-errors", text: /только фильмом или сериалом/
  end

  test "invalid title is not saved and form errors are shown" do
    log_in_as(users(:admin_user))

    assert_no_difference("Title.count") do
      post admin_titles_path, params: { title: valid_title_params.merge(name: "") }
    end

    assert_response :unprocessable_content
    assert_select ".form-errors"
    assert_select "form.admin-title-form"
  end

  private

  def log_in_as(user)
    post login_path, params: { email: user.email, password: "password123" }
    assert_redirected_to root_path
  end

  def valid_title_params
    {
      name: "Новый сериал",
      kind: "Фильм",
      description: "Описание новой записи каталога.",
      release_year: 2025,
      rating: 8.2,
      poster_url: "https://example.com/new-title.jpg"
    }
  end
end
