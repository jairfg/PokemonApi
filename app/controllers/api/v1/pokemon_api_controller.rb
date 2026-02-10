module Api
  module V1
    class PokemonApiController < ApplicationController
      MAX_LIMIT = 100
      DEFAULT_LIMIT = 20

      # GET /api/v1/pokemon
      # GET /api/v1/pokemon?query=pikachu
      # GET /api/v1/pokemon?limit=10&offset=20
      def index
        params[:query].present? ? handle_search : handle_list
      end

      # GET /api/v1/pokemon/:id
      def show
        pokemon = pokemon_service.get_pokemon_details(params[:id])

        if pokemon
          render json: pokemon
        else
          render json: { error: "Pokémon not found" }, status: :not_found
        end
      end

      private

      def pokemon_service
        @pokemon_service ||= PokemonApiService.new
      end

      def handle_search
        pokemon = pokemon_service.search_pokemon(params[:query])

        if pokemon
          render json: { results: [ pokemon ], total: 1, query: params[:query] }
        else
          render json: { error: "Pokémon not found", query: params[:query] }, status: :not_found
        end
      end

      def handle_list
        results = pokemon_service.list_pokemon(limit, offset)

        render json: { results:, limit:, offset:, count: results.size }
      end

      def limit
        value = params[:limit]&.to_i || DEFAULT_LIMIT
        [ value, MAX_LIMIT ].min
      end

      def offset
        value = params[:offset]&.to_i || 0
        [ value, 0 ].max
      end
    end
  end
end
