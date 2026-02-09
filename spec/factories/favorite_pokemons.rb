FactoryBot.define do
  factory :favorite_pokemon do
    pokeapi_id { 1 }
    name { "MyString" }
    pokemon_type { "MyString" }
    height { 1 }
    weight { 1 }
    sprite_url { "MyString" }
    nickname { "MyString" }
    captured_at { "2026-02-09 08:09:29" }
    average_rating { "9.99" }
  end
end
