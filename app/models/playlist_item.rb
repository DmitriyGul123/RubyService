class PlaylistItem < ApplicationRecord
  belongs_to :playlist
  belongs_to :title

  validates :title_id, uniqueness: { scope: :playlist_id }
  validate :title_must_be_a_film_or_series

  private

  def title_must_be_a_film_or_series
    return if title.nil? || Playlist::CONTENT_KINDS.include?(title.kind)

    errors.add(:title, "может быть только фильмом или сериалом")
  end
end
