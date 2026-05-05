class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :slug
      t.string :publisher
      t.string :year
      t.text :summary
      t.references :author, null: false, foreign_key: true

      t.timestamps
    end
  end
end
