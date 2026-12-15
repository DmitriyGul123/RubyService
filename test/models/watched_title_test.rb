require "test_helper"

class WatchedTitleTest < ActiveSupport::TestCase
  test "a title can only be marked watched once per user" do
    user = users(:first_user)
    user.watched_title_records.create!(title: titles(:dune))
    duplicate = WatchedTitle.new(user: user, title: titles(:dune))

    assert_not duplicate.valid?
    assert duplicate.errors[:title_id].any?
  end

  test "only films and series can be marked watched" do
    watched_title = WatchedTitle.new(user: users(:first_user), title: titles(:hades))

    assert_not watched_title.valid?
    assert watched_title.errors[:title].any?
  end
end
