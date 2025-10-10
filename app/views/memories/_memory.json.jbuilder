json.extract! memory, :id, :title, :latitude, :longitude, :year, :month, :image_url, :description, :created_at, :updated_at
json.url memory_url(memory, format: :json)
