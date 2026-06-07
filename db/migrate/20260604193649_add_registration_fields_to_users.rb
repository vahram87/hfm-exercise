class AddRegistrationFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :first_name, :string, null: false
    add_column :users, :last_name, :string, null: false
    add_column :users, :country, :string, null: false
    add_column :users, :country_code, :integer, null: false
    add_column :users, :phone, :string, null: false
    add_column :users, :terms_accepted, :boolean, default: false, null: false
  end
end
