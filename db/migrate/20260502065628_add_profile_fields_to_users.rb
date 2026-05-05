class AddProfileFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :city, :string
    add_column :users, :occupation, :string
    add_column :users, :title, :string
    add_column :users, :institution, :string
    add_column :users, :interests, :text
    add_column :users, :website, :string
    add_column :users, :profile_completed, :boolean
  end
end
