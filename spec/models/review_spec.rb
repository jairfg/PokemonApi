require 'rails_helper'

RSpec.describe Review, type: :model do
  describe 'validations' do
    let(:pokemon) { create(:favorite_pokemon) }

    it 'is valid with valid attributes' do
      review = build(:review, favorite_pokemon: pokemon)
      expect(review).to be_valid
    end

    it 'is not valid without trainer_name' do
      review = build(:review, trainer_name: nil, favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:trainer_name]).to include("can't be blank")
    end

    it 'is not valid with trainer_name shorter than 3 characters' do
      review = build(:review, trainer_name: 'Ab', favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:trainer_name]).to include("is too short (minimum is 3 characters)")
    end

    it 'is not valid without rating' do
      review = build(:review, rating: nil, favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:rating]).to include("can't be blank")
    end

    it 'is not valid with rating less than 1' do
      review = build(:review, rating: 0, favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:rating]).to include("must be greater than or equal to 1")
    end

    it 'is not valid with rating greater than 10' do
      review = build(:review, rating: 11, favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:rating]).to include("must be less than or equal to 10")
    end

    it 'is not valid with non-integer rating' do
      review = build(:review, rating: 8.5, favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:rating]).to include("must be an integer")
    end

    it 'is valid without comment' do
      review = build(:review, comment: nil, favorite_pokemon: pokemon)
      expect(review).to be_valid
    end

    it 'is not valid with comment shorter than 10 characters' do
      review = build(:review, comment: 'Short', favorite_pokemon: pokemon)
      expect(review).not_to be_valid
      expect(review.errors[:comment]).to include("is too short (minimum is 10 characters)")
    end

    it 'is valid with empty comment' do
      review = build(:review, comment: '', favorite_pokemon: pokemon)
      expect(review).to be_valid
    end

    it 'is not valid without favorite_pokemon' do
      review = build(:review, favorite_pokemon: nil)
      expect(review).not_to be_valid
    end
  end

  describe 'associations' do
    it 'belongs to favorite_pokemon' do
      association = described_class.reflect_on_association(:favorite_pokemon)
      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe 'scopes' do
    let(:pokemon) { create(:favorite_pokemon) }

    describe '.positive' do
      it 'returns reviews with rating >= 7' do
        positive1 = create(:review, rating: 10, favorite_pokemon: pokemon)
        positive2 = create(:review, rating: 7, favorite_pokemon: pokemon)
        neutral = create(:review, rating: 6, favorite_pokemon: pokemon)

        result = Review.positive

        expect(result).to include(positive1, positive2)
        expect(result).not_to include(neutral)
      end
    end

    describe '.negative' do
      it 'returns reviews with rating < 5' do
        negative1 = create(:review, rating: 3, favorite_pokemon: pokemon)
        negative2 = create(:review, rating: 4, favorite_pokemon: pokemon)
        neutral = create(:review, rating: 5, favorite_pokemon: pokemon)

        result = Review.negative

        expect(result).to include(negative1, negative2)
        expect(result).not_to include(neutral)
      end
    end

    describe '.recent' do
      it 'orders by created_at descending' do
        old_review = create(:review, favorite_pokemon: pokemon, created_at: 2.days.ago)
        new_review = create(:review, favorite_pokemon: pokemon, created_at: 1.hour.ago)

        result = Review.recent

        expect(result.first).to eq(new_review)
        expect(result.last).to eq(old_review)
      end
    end
  end

  describe 'callbacks' do
    let(:pokemon) { create(:favorite_pokemon) }

    describe 'after_save' do
      it 'updates pokemon average_rating when review is created' do
        expect(pokemon.average_rating).to eq(0.0)

        create(:review, favorite_pokemon: pokemon, rating: 10)

        pokemon.reload
        expect(pokemon.average_rating).to eq(10.0)
      end

      it 'updates pokemon average_rating when review is updated' do
        review = create(:review, favorite_pokemon: pokemon, rating: 10)
        pokemon.reload
        expect(pokemon.average_rating).to eq(10.0)

        review.update(rating: 8)

        pokemon.reload
        expect(pokemon.average_rating).to eq(8.0)
      end

      it 'calculates correct average with multiple reviews' do
        create(:review, favorite_pokemon: pokemon, rating: 10)
        create(:review, favorite_pokemon: pokemon, rating: 8)
        create(:review, favorite_pokemon: pokemon, rating: 9)

        pokemon.reload
        expect(pokemon.average_rating).to eq(9.0)
      end
    end

    describe 'after_destroy' do
      it 'updates pokemon average_rating when review is deleted' do
        review1 = create(:review, favorite_pokemon: pokemon, rating: 10)
        review2 = create(:review, favorite_pokemon: pokemon, rating: 8)

        pokemon.reload
        expect(pokemon.average_rating).to eq(9.0)

        review1.destroy

        pokemon.reload
        expect(pokemon.average_rating).to eq(8.0)
      end

      it 'sets average_rating to 0 when last review is deleted' do
        review = create(:review, favorite_pokemon: pokemon, rating: 10)

        pokemon.reload
        expect(pokemon.average_rating).to eq(10.0)

        review.destroy

        pokemon.reload
        expect(pokemon.average_rating).to eq(0.0)
      end
    end
  end
end
