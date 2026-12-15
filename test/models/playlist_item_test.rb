require "test_helper"

class PlaylistItemTest < ActiveSupport::TestCase
  test "a title can only appear once in a playlist" do
    playlist = Playlist.create!(user: users(:first_user), name: "На выходные")
    playlist.playlist_items.create!(title: titles(:dune))
    duplicate = PlaylistItem.new(playlist: playlist, title: titles(:dune))

    assert_not duplicate.valid?
    assert duplicate.errors[:title_id].any?
  end

  test "only films and series can be added to playlists" do
    playlist = Playlist.create!(user: users(:first_user), name: "На выходные")
    item = PlaylistItem.new(playlist: playlist, title: titles(:hades))

    assert_not item.valid?
    assert item.errors[:title].any?
  end
end
