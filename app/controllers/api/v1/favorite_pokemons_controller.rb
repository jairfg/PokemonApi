module Api
  module V1
    class FavoritePokemonsController < ApplicationController
      before_action :set_pokemon, only: [ :show, :update, :destroy ]

      # GET /api/v1/favorite_pokemons
      # GET /api/v1/favorite_pokemons?type=fire
      # GET /api/v1/favorite_pokemons?top_rated=true
      def index
        @pokemons = FavoritePokemon.all
        @pokemons = apply_filters(@pokemons)

        render json: @pokemons
      end

      # GET /api/v1/favorite_pokemons/:id
      def show
        render json: @pokemon, include: :reviews
      end

      # POST /api/v1/favorite_pokemons
      def create
        @pokemon = FavoritePokemon.new(pokemon_params)

        if @pokemon.save
          render json: @pokemon, status: :created
        else
          render json: { errors: @pokemon.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH /api/v1/favorite_pokemons/:id
      def update
        if @pokemon.update(pokemon_params)
          render json: @pokemon
        else
          render json: { errors: @pokemon.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/favorite_pokemons/:id
      def destroy
        @pokemon.destroy
        head :no_content
      end

      private

      def set_pokemon
        @pokemon = FavoritePokemon.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Pokémon not found" }, status: :not_found
      end

      def apply_filters(scope)
        scope = scope.by_type(params[:type]) if params[:type].present?
        scope = scope.top_rated.limit(10) if params[:top_rated] == "true"
        scope
      end

      def pokemon_params
        params.require(:favorite_pokemon).permit(
          :pokeapi_id, :name, :pokemon_type, :height,
          :weight, :sprite_url, :nickname
        )
      end
    end
  end
end
