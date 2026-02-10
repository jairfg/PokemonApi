class Review < ApplicationRecord
  belongs_to :favorite_pokemon

  validates :trainer_name, presence: true,
                           length: { minimum: 3 }
  validates :rating, presence: true,
                     numericality: {
                       only_integer: true,
                       greater_than_or_equal_to: 1,
                       less_than_or_equal_to: 10
                     }
  validates :comment, length: { minimum: 10 },
                      allow_blank: true

  scope :positive, -> { where("rating >= ?", 7) }
  scope :negative, -> { where("rating < ?", 5) }
  scope :recent, -> { order(created_at: :desc) }

  after_save :update_pokemon_rating
  after_destroy :update_pokemon_rating

  private

  def update_pokemon_rating = favorite_pokemon.update_average_rating
end
