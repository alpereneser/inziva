class CreateAuthors < ActiveRecord::Migration[8.1]
  def change
    create_table :authors do |t|
      t.string :name
      t.string :slug
      t.text :bio
      t.string :birth_year
      t.string :expertise

      t.timestamps
    end
  end
end
