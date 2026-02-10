module Api
  module V1
    class ReviewsController < ApplicationController
      before_action :set_review, only: [ :show, :update, :destroy ]
      before_action :set_pokemon, only: [ :index, :create ]

      # GET /api/v1/favorite_pokemons/:favorite_pokemon_id/reviews
      def index
        @reviews = @pokemon.reviews.recent
        render json: @reviews
      end

      # POST /api/v1/favorite_pokemons/:favorite_pokemon_id/reviews
      def create
        @review = @pokemon.reviews.new(review_params)

        if @review.save
          render json: @review, status: :created
        else
          render json: { errors: @review.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # GET /api/v1/reviews/:id
      def show
        render json: @review
      end

      # PATCH /api/v1/reviews/:id
      def update
        if @review.update(review_params)
          render json: @review
        else
          render json: { errors: @review.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/reviews/:id
      def destroy
        @review.destroy
        head :no_content
      end

      private

      def set_review
        @review = Review.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Review not found" }, status: :not_found
      end

      def set_pokemon
        @pokemon = FavoritePokemon.find(params[:favorite_pokemon_id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Pokémon not found" }, status: :not_found
      end

      def review_params
        params.require(:review).permit(:trainer_name, :rating, :comment)
      end
    end
  end
end
