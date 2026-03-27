class PexelsClient
    include HTTParty
    base_uri "https://api.pexels.com/v1"

    def initialize
        @headers = {
            "Authorization" => ENV["PEXELS_API_KEY"]
        }
    end

    def search_photos(query, per_page = 10)
        self.class.get("/search",
            headers: @headers,
            query: {
                query: query,
                per_page: per_page
            }
        )
        end
    end