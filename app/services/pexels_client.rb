class PexelsClient
    include HTTParty
    base_uri "https://api.pexels.com/v1"

    def initialize
        @headers = {
            "Authorization" => ENV["PEXELS_API_KEY"]
        }
    end

    def search_photos(collection_id)
        response = self.class.get("/collections/#{collection_id}",
        headers: @headers)

        return [] unless response.success?

        response.parsed_response["media"] || []
    end
end
