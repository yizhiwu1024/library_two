admin = User.find_or_initialize_by(email: "admin@library.com")
admin.assign_attributes(
  name: "System Admin",
  password: "123456",
  password_confirmation: "123456",
  role: :admin,
  status: :active
)
admin.save!
admin.user_profile&.destroy
admin.create_user_profile!(phone: "000-000-0000", address: "Admin Office")

member = User.find_or_initialize_by(email: "user@library.com")
member.assign_attributes(
  name: "Test Member",
  password: "123456",
  password_confirmation: "123456",
  role: :member,
  status: :active
)
member.save!
member.user_profile&.destroy
member.create_user_profile!(phone: "111-222-3333", address: "Student Residence")

["Computer Science", "Mathematics", "Literature", "History", "Physics"].each do |name|
  Category.find_or_create_by!(name: name)
end

books_data = [
  ["Clean Code", "Robert C. Martin", "9780132350884", "Computer Science", 4],
  ["Design Patterns", "Erich Gamma", "9780201633610", "Computer Science", 3],
  ["The Pragmatic Programmer", "Andrew Hunt", "9780135957059", "Computer Science", 4],
  ["Discrete Mathematics and Its Applications", "Kenneth Rosen", "9780073383095", "Mathematics", 5],
  ["Calculus", "James Stewart", "9781285741550", "Mathematics", 3],
  ["A Brief History of Time", "Stephen Hawking", "9780553380163", "Physics", 3],
  ["Pride and Prejudice", "Jane Austen", "9780141439518", "Literature", 2],
  ["1984", "George Orwell", "9780451524935", "Literature", 3],
  ["Sapiens", "Yuval Noah Harari", "9780062316110", "History", 4]
]

books_data.each do |title, author, isbn, category_name, total|
  category = Category.find_by!(name: category_name)
  book = Book.find_or_initialize_by(isbn: isbn)
  book.assign_attributes(
	title: title,
	author: author,
	publisher: "N/A",
	description: "#{title} description.",
  image_name: "default-cover.svg",
	category: category,
	total_copies: total,
	available_copies: total
  )
  book.save!
end

unavailable_isbns = ["9780201633610", "9780141439518"]
Book.where(isbn: unavailable_isbns).find_each do |book|
  book.update!(available_copies: 0)
end

overdue_book = Book.find_by!(isbn: "9780132350884")
overdue_borrowing = member.borrowings.find_or_initialize_by(book: overdue_book, status: :overdue)
overdue_borrowing.assign_attributes(
  borrowed_on: Date.current - 20,
  due_on: Date.current - 10,
  returned_on: nil,
  renewal_count: 0
)
overdue_borrowing.save!

overdue_book.update!(available_copies: [overdue_book.available_copies - 1, 0].max)

puts "Seed completed."
puts "Admin account: admin@library.com / 123456"
puts "Member account: user@library.com / 123456"
