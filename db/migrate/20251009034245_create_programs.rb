class CreatePrograms < ActiveRecord::Migration[8.0]
  def change
    create_table :programs do |t|
      t.string :title
      t.text :description
      t.text :requirements

      t.timestamps
    end
  end
end
