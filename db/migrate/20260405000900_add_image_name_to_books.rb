class AddImageNameToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :image_name, :string
  end
end

