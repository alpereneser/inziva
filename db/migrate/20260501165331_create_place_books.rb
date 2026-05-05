class CreatePlaceBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :place_books do |t|
      t.references :place, null: false, foreign_key: true
      t.references :book, null: false, foreign_key: true
      t.string :note

      t.timestamps
    end
  end
end
