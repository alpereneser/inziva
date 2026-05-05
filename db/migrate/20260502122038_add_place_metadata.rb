# ============================================================
# Mekan Metadata — Ek alanlar
# ============================================================
class AddPlaceMetadata < ActiveRecord::Migration[8.1]
  def change
    add_column :places, :era_period, :string
    add_column :places, :richness_score, :integer, default: 0
    add_column :places, :protection_status, :string
    add_column :places, :place_status_info, :string
    add_column :places, :submitted_by_id, :integer
    add_column :places, :approved_by_id, :integer
  end
end
