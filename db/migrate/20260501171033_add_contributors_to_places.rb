class AddContributorsToPlaces < ActiveRecord::Migration[8.1]
  def change
    add_column :places, :submitted_by_id, :integer
    add_column :places, :approved_by_id, :integer
  end
end
