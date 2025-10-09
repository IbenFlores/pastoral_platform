json.extract! help_center, :id, :name, :address, :latitude, :longitude, :phone, :description, :needs, :created_at, :updated_at
json.url help_center_url(help_center, format: :json)
