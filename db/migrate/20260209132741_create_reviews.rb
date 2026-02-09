class CreateReviews < ActiveRecord::Migration[7.2]
  def change
    create_table :reviews do |t|
      t.string :trainer_name, null: false
      t.integer :rating, null: false
      t.text :comment
      t.references :favorite_pokemon, null: false, foreign_key: true

      t.timestamps
    end
  end
end
