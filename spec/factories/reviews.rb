FactoryBot.define do
  factory :review do
    trainer_name { "MyString" }
    rating { 1 }
    comment { "MyText" }
    favorite_pokemon { nil }
  end
end
