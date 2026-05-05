class AddPushSubscriptionToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :push_endpoint, :text
    add_column :users, :push_p256dh, :string
    add_column :users, :push_auth, :string
  end
end
