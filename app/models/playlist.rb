class Playlist < ApplicationRecord
  CONTENT_KINDS = %w[Фильм Сериал].freeze

  belongs_to :user
  has_many :playlist_items, dependent: :destroy
  has_many :titles, through: :playlist_items

  validates :name, presence: true, length: { maximum: 80 }, uniqueness: { scope: :user_id, case_sensitive: false }
end
