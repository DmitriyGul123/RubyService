class WatchedTitle < ApplicationRecord
  CONTENT_KINDS = %w[Фильм Сериал].freeze

  belongs_to :user
  belongs_to :title

  validates :title_id, uniqueness: { scope: :user_id }
  validate :title_must_be_a_film_or_series

  private

  def title_must_be_a_film_or_series
    return if title.nil? || CONTENT_KINDS.include?(title.kind)

    errors.add(:title, "может быть только фильмом или сериалом")
  end
end
