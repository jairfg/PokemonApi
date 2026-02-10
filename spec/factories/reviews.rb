FactoryBot.define do
  factory :review do
    association :favorite_pokemon
    trainer_name { Faker::Name.name }
    rating { rand(1..10) }
    comment { Faker::Lorem.sentence(word_count: 10) }
  end
end
