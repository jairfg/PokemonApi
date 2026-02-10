class ChangeAverageRatingPrecision < ActiveRecord::Migration[7.0]
  def change
    change_column :favorite_pokemons, :average_rating, :decimal, precision: 4, scale: 2, default: 0.0
  end
end
