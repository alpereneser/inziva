class CreateSavedPlaces < ActiveRecord::Migration[8.1]
  def change
    create_table :saved_places do |t|
      t.references :user, null: false, foreign_key: true
      t.references :place, null: false, foreign_key: true

      t.timestamps
    end
  end
end
