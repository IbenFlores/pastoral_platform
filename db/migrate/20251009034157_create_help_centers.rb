class CreateHelpCenters < ActiveRecord::Migration[8.0]
  def change
    create_table :help_centers do |t|
      t.string :name
      t.string :address
      t.float :latitude
      t.float :longitude
      t.string :phone
      t.text :description
      t.text :needs

      t.timestamps
    end
  end
end
