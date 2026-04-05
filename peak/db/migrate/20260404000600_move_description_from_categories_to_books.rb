class MoveDescriptionFromCategoriesToBooks < ActiveRecord::Migration[8.1]
  def change
    remove_column :categories, :description, :text
    add_column :books, :description, :text, null: false, default: ""
  end
end

