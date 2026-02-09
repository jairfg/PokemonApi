class CreateFavoritePokemons < ActiveRecord::Migration[7.2]
  def change
    create_table :favorite_pokemons do |t|
      t.integer :pokeapi_id, null: false
      t.string :name, null: false
      t.string :pokemon_type, null: false
      t.integer :height
      t.integer :weight
      t.string :sprite_url
      t.string :nickname
      t.datetime :captured_at, default: -> { 'CURRENT_TIMESTAMP' }
      t.decimal :average_rating, precision: 3, scale: 2, default: 0.0

      t.timestamps
    end

    add_index :favorite_pokemons, :pokeapi_id, unique: true
  end
end
