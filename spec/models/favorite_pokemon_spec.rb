require 'rails_helper'

RSpec.describe FavoritePokemon, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      pokemon = build(:favorite_pokemon)
      expect(pokemon).to be_valid
    end

    it 'is not valid without pokeapi_id' do
      pokemon = build(:favorite_pokemon, pokeapi_id: nil)
      expect(pokemon).not_to be_valid
      expect(pokemon.errors[:pokeapi_id]).to include("can't be blank")
    end

    it 'is not valid with duplicate pokeapi_id' do
      create(:favorite_pokemon, pokeapi_id: 1)
      pokemon = build(:favorite_pokemon, pokeapi_id: 1)
      expect(pokemon).not_to be_valid
      expect(pokemon.errors[:pokeapi_id]).to include("has already been taken")
    end

    it 'is not valid without name' do
      pokemon = build(:favorite_pokemon, name: nil)
      expect(pokemon).not_to be_valid
    end

    it 'is not valid with name shorter than 2 characters' do
      pokemon = build(:favorite_pokemon, name: 'a')
      expect(pokemon).not_to be_valid
    end

    it 'is not valid without pokemon_type' do
      pokemon = build(:favorite_pokemon, pokemon_type: nil)
      expect(pokemon).not_to be_valid
    end

    it 'is not valid with average_rating above 10' do
      pokemon = build(:favorite_pokemon, average_rating: 11.0)
      expect(pokemon).not_to be_valid
    end

    it 'is not valid with average_rating below 0' do
      pokemon = build(:favorite_pokemon, average_rating: -1.0)
      expect(pokemon).not_to be_valid
    end
  end

  describe 'associations' do
    it 'has many reviews' do
      association = described_class.reflect_on_association(:reviews)
      expect(association.macro).to eq(:has_many)
    end

    it 'destroys associated reviews when destroyed' do
      pokemon = create(:favorite_pokemon)
      create_list(:review, 3, favorite_pokemon: pokemon)

      expect { pokemon.destroy }.to change { Review.count }.by(-3)
    end
  end

  describe 'scopes' do
    describe '.by_type' do
      it 'returns pokemon of specified type' do
        fire_pokemon = create_list(:favorite_pokemon, 2, pokemon_type: 'fire')
        water_pokemon = create(:favorite_pokemon, pokemon_type: 'water')

        result = FavoritePokemon.by_type('fire')

        expect(result).to match_array(fire_pokemon)
        expect(result).not_to include(water_pokemon)
      end
    end

    describe '.top_rated' do
      it 'returns pokemon with rating >= 8.0' do
        high_rated = create(:favorite_pokemon, average_rating: 9.0)
        mid_rated = create(:favorite_pokemon, average_rating: 7.0)

        result = FavoritePokemon.top_rated

        expect(result).to include(high_rated)
        expect(result).not_to include(mid_rated)
      end

      it 'orders by rating descending' do
        pokemon1 = create(:favorite_pokemon, average_rating: 8.5)
        pokemon2 = create(:favorite_pokemon, average_rating: 9.5)
        pokemon3 = create(:favorite_pokemon, average_rating: 8.0)

        result = FavoritePokemon.top_rated

        expect(result.first).to eq(pokemon2)
        expect(result.second).to eq(pokemon1)
      end
    end

    describe '.recently_added' do
      it 'returns last 10 pokemon' do
        create_list(:favorite_pokemon, 15)

        result = FavoritePokemon.recently_added

        expect(result.count).to eq(10)
      end

      it 'orders by captured_at descending' do
        old_pokemon = create(:favorite_pokemon, captured_at: 2.days.ago)
        new_pokemon = create(:favorite_pokemon, captured_at: 1.hour.ago)

        result = FavoritePokemon.recently_added

        expect(result.first).to eq(new_pokemon)
      end
    end

    describe '.with_nickname' do
      it 'returns only pokemon with nickname' do
        with_nick = create(:favorite_pokemon, nickname: 'Sparky')
        without_nick = create(:favorite_pokemon, nickname: nil)

        result = FavoritePokemon.with_nickname

        expect(result).to include(with_nick)
        expect(result).not_to include(without_nick)
      end
    end
  end

  describe '#display_name' do
    it 'returns nickname when present' do
      pokemon = build(:favorite_pokemon, name: 'pikachu', nickname: 'Sparky')
      expect(pokemon.display_name).to eq('Sparky')
    end

    it 'returns capitalized name when nickname is nil' do
      pokemon = build(:favorite_pokemon, name: 'pikachu', nickname: nil)
      expect(pokemon.display_name).to eq('Pikachu')
    end

    it 'returns capitalized name when nickname is empty string' do
      pokemon = build(:favorite_pokemon, name: 'charizard', nickname: '')
      expect(pokemon.display_name).to eq('Charizard')
    end
  end

  describe '#update_average_rating' do
    it 'calculates average of all reviews' do
      pokemon = create(:favorite_pokemon)
      create(:review, favorite_pokemon: pokemon, rating: 10)
      create(:review, favorite_pokemon: pokemon, rating: 8)

      pokemon.update_average_rating

      expect(pokemon.average_rating).to eq(9.0)
    end

    it 'sets to 0.0 when no reviews' do
      pokemon = create(:favorite_pokemon)

      pokemon.update_average_rating

      expect(pokemon.average_rating).to eq(0.0)
    end
  end

  describe 'callbacks' do
    it 'sets captured_at before validation on create' do
      pokemon = build(:favorite_pokemon, captured_at: nil)
      pokemon.valid?

      expect(pokemon.captured_at).not_to be_nil
    end

    it 'does not override captured_at if already set' do
      time = 2.days.ago
      pokemon = build(:favorite_pokemon, captured_at: time)
      pokemon.valid?

      expect(pokemon.captured_at).to be_within(1.second).of(time)
    end
  end
end
