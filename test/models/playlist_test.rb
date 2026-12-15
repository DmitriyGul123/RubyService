require "test_helper"

class PlaylistTest < ActiveSupport::TestCase
  test "requires a name" do
    playlist = Playlist.new(user: users(:first_user))

    assert_not playlist.valid?
    assert playlist.errors[:name].any?
  end

  test "playlist names are unique per user ignoring case" do
    Playlist.create!(user: users(:first_user), name: "На вечер")
    duplicate = Playlist.new(user: users(:first_user), name: "НА ВЕЧЕР")

    assert_not duplicate.valid?
    assert duplicate.errors[:name].any?
  end

  test "different users may use the same playlist name" do
    Playlist.create!(user: users(:first_user), name: "Избранное")
    playlist = Playlist.new(user: users(:second_user), name: "Избранное")

    assert_predicate playlist, :valid?
  end
end
