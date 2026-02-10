class FavoritePokemon < ApplicationRecord
  has_many :reviews, dependent: :destroy

  validates :pokeapi_id, presence: true,
                         uniqueness: true,
                         numericality: { greater_than: 0 }
  validates :name, presence: true,
                   length: { minimum: 2 }
  validates :pokemon_type, presence: true
  validates :average_rating, numericality: {
    greater_than_or_equal_to: 0.0,
    less_than_or_equal_to: 10.0
  }, allow_nil: true

  before_validation :set_captured_at, on: :create

  scope :by_type, ->(type) { where(pokemon_type: type) }
  scope :top_rated, -> { where("average_rating >= ?", 8.0).order(average_rating: :desc) }
  scope :recently_added, -> { order(captured_at: :desc).limit(10) }
  scope :with_nickname, -> { where.not(nickname: nil) }

  def display_name
    nickname.presence || name.capitalize
  end

  def update_average_rating
    avg = reviews.average(:rating)
    update_column(:average_rating, avg || 0.0)
  end

  private

  def set_captured_at
    self.captured_at ||= Time.current # If captured_at is empty, it is filled with the current date.
  end
end
