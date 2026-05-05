class AddEmailVerificationToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :email_verified, :boolean
    add_column :users, :email_token, :string
    add_column :users, :email_token_sent_at, :datetime
  end
end
