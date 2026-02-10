FactoryBot.define do
  factory :favorite_pokemon do
    sequence(:pokeapi_id) { |n| n }
    name { Faker::Games::Pokemon.name.downcase }
    pokemon_type { %w[fire water grass electric ice fighting poison ground flying psychic bug rock ghost dragon dark steel fairy].sample }
    height { rand(1..20) }
    weight { rand(10..200) }
    sprite_url { "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/#{pokeapi_id}.png" }
    nickname { [ Faker::Name.first_name, nil ].sample }
    average_rating { 0.0 }
  end
end
