require "test_helper"

class PlaylistsTest < ActionDispatch::IntegrationTest
  test "guest is redirected to login when opening playlists" do
    get playlists_path

    assert_redirected_to login_path
  end

  test "user can create a named playlist and see it in their list" do
    log_in_as(users(:first_user))

    assert_difference("Playlist.count", 1) do
      post playlists_path, params: { playlist: { name: "На выходные" } }
    end

    assert_redirected_to playlists_path
    follow_redirect!
    assert_select ".playlist-card strong", text: "На выходные"
  end

  test "invalid playlist name is reported without saving" do
    log_in_as(users(:first_user))

    assert_no_difference("Playlist.count") do
      post playlists_path, params: { playlist: { name: " " } }
    end

    assert_response :unprocessable_content
    assert_select ".form-errors"
  end

  test "user can add and remove films and series from a playlist" do
    user = users(:first_user)
    playlist = user.playlists.create!(name: "Вечер кино")
    log_in_as(user)

    assert_difference("PlaylistItem.count", 1) do
      post playlist_playlist_items_path(playlist), params: { title_id: titles(:dune).id }
    end

    assert_redirected_to playlist_path(playlist)
    follow_redirect!
    assert_select ".playlist-title-row h2", text: titles(:dune).name

    item = playlist.playlist_items.find_by!(title: titles(:dune))
    assert_difference("PlaylistItem.count", -1) do
      delete playlist_playlist_item_path(playlist, item)
    end
    assert_redirected_to playlist_path(playlist)
  end

  test "user cannot access another user's playlist" do
    playlist = users(:first_user).playlists.create!(name: "Личное")
    log_in_as(users(:second_user))

    get playlist_path(playlist)

    assert_response :not_found
  end

  test "games cannot be added to a playlist" do
    playlist = users(:first_user).playlists.create!(name: "Только кино")
    log_in_as(users(:first_user))

    assert_no_difference("PlaylistItem.count") do
      post playlist_playlist_items_path(playlist), params: { title_id: titles(:hades).id }
    end

    assert_response :not_found
  end

  private

  def log_in_as(user)
    post login_path, params: { email: user.email, password: "password123" }
    assert_redirected_to root_path
  end
end
