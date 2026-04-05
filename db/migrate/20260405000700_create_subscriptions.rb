class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
	create_table :subscriptions do |t|
	  t.string :email, null: false
	  t.integer :status, null: false, default: 0
	  t.datetime :confirmed_at

	  t.timestamps
	end

	add_index :subscriptions, :email, unique: true
	add_index :subscriptions, :status
  end
end

