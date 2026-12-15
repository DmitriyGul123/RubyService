require "test_helper"

class RandomTitlesTest < ActionDispatch::IntegrationTest
  test "guest is redirected to login" do
    get random_title_path

    assert_redirected_to login_path
  end

  test "random selection only returns an unwatched film of the selected type" do
    user = users(:first_user)
    target = titles(:dune)
    Title.where(kind: "Фильм").where.not(id: target.id).each do |title|
      user.watched_title_records.create!(title: title)
    end
    log_in_as(user)

    get random_title_path, params: { kind: "Фильм" }

    assert_response :success
    assert_select ".random-result-copy h2", text: target.name
    assert_select ".random-result-poster .poster-type", text: "Фильм"
  end

  test "watched status is per user and movies already watched by another account remain eligible" do
    first_user = users(:first_user)
    second_user = users(:second_user)
    target = titles(:dune)
    first_user.watched_title_records.create!(title: target)
    Title.where(kind: "Фильм").where.not(id: target.id).each do |title|
      second_user.watched_title_records.create!(title: title)
    end
    log_in_as(second_user)

    get random_title_path, params: { kind: "Фильм" }

    assert_response :success
    assert_select ".random-result-copy h2", text: target.name
  end

  test "shows an empty state when all films are marked watched" do
    user = users(:first_user)
    Title.where(kind: "Фильм").each do |title|
      user.watched_title_records.create!(title: title)
    end
    log_in_as(user)

    get random_title_path, params: { kind: "Фильм" }

    assert_response :success
    assert_select ".random-empty-state"
  end

  test "user can mark and unmark a film as watched" do
    user = users(:first_user)
    title = titles(:dune)
    log_in_as(user)

    assert_difference("WatchedTitle.count", 1) do
      post title_watched_title_path(title)
    end
    assert user.watched_title_records.exists?(title: title)

    assert_difference("WatchedTitle.count", -1) do
      delete title_watched_title_path(title)
    end
    assert_not user.watched_title_records.exists?(title: title)
  end

  test "games are not available in the watch picker or watched status" do
    log_in_as(users(:first_user))

    get random_title_path, params: { kind: "Игра" }
    assert_response :not_found

    post title_watched_title_path(titles(:hades))
    assert_response :not_found
  end

  private

  def log_in_as(user)
    post login_path, params: { email: user.email, password: "password123" }
    assert_redirected_to root_path
  end
end
