class CreateMedia < ActiveRecord::Migration[8.1]
  def change
    create_table :media do |t|
      t.string :title
      t.string :slug
      t.string :source
      t.string :duration
      t.string :media_type
      t.string :embed_id
      t.references :place, null: false, foreign_key: true

      t.timestamps
    end
  end
end
