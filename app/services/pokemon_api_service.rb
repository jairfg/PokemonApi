class PokemonApiService
  include HTTParty
  base_uri "https://pokeapi.co/api/v2"

  def get_pokemon_details(id_or_name)
    response = self.class.get("/pokemon/#{id_or_name}")

    return format_pokemon_data(response.parsed_response) if response.success?

    Rails.logger.error "PokéAPI Error: #{response.code} for #{id_or_name}"
    nil
  end

  def search_pokemon(query) = get_pokemon_details(query.downcase.strip)

  def list_pokemon(limit = 20, offset = 0)
    response = self.class.get("/pokemon", query: { limit:, offset: })
    return response.parsed_response["results"] if response.success?

    Rails.logger.error "PokéAPI Error: #{response.code} for list"
    []
  end

  private

  def format_pokemon_data(data)
    {
      id: data["id"],
      name: data["name"],
      types: data["types"].map { |t| t["type"]["name"] },
      height: data["height"],
      weight: data["weight"],
      sprite_url: data["sprites"]["front_default"]
    }
  end
end
