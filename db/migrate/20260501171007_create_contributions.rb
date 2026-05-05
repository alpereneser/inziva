class CreateContributions < ActiveRecord::Migration[8.1]
  def change
    create_table :contributions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :place, null: false, foreign_key: true
      t.string :contribution_type
      t.integer :status, default: 0
      t.jsonb :data, default: {}
      t.references :reviewer, null: true, foreign_key: { to_table: :users }
      t.datetime :reviewed_at
      t.string :reject_reason

      t.timestamps
    end
  end
end
