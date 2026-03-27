class StaticPagesController < ApplicationController
  def home
    if params[:collection_id].present?
      pexels_client = PexelsClient.new
      @photos = pexels_client.collection_photos(params[:collection_id])
    else
      @photos = []
    end
  end
end
