module Api
  module V1
    class StatsController < ApplicationController
      # GET /api/v1/stats
      def index
        render json: {
          total_favorites:, total_reviews:, average_rating:,
          most_captured_type:, recently_captured_count:, top_pokemon:, types_distribution:
        }
      end

      private

      def total_favorites
        FavoritePokemon.count
      end

      def total_reviews
        Review.count
      end

      def average_rating
        FavoritePokemon.average(:average_rating)&.round(2) || 0.0
      end

      def most_captured_type
        FavoritePokemon.group(:pokemon_type)
                      .count
                      .max_by { |_type, count| count }
                      &.first || "N/A"
      end

      def recently_captured_count
        FavoritePokemon.recently_added.count
      end

      def top_pokemon
        pokemon = FavoritePokemon.top_rated.first

        return nil unless pokemon

        {
          id: pokemon.id,
          name: pokemon.display_name,
          rating: pokemon.average_rating
        }
      end

      def types_distribution
        FavoritePokemon.group(:pokemon_type).count
      end
    end
  end
end
