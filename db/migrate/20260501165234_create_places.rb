class CreatePlaces < ActiveRecord::Migration[8.1]
  def change
    create_table :places do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.text :long_description
      t.float :latitude
      t.float :longitude
      t.string :year
      t.string :district
      t.string :city
      t.string :architect
      t.string :era
      t.string :image_url
      t.integer :status
      t.text :visit_info
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
