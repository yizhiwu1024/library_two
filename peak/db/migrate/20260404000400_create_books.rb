class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.string :isbn, null: false
      t.string :publisher
      t.date :published_on
      t.integer :total_copies, null: false, default: 1
      t.integer :available_copies, null: false, default: 1
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :books, :isbn, unique: true
    add_index :books, :title
    add_index :books, :author
    add_check_constraint :books, "total_copies >= 0", name: "books_total_copies_non_negative"
    add_check_constraint :books, "available_copies >= 0", name: "books_available_copies_non_negative"
    add_check_constraint :books, "available_copies <= total_copies", name: "books_available_lte_total"
  end
end

