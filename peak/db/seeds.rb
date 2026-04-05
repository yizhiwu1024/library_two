# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Seed data for local and Heroku environments.

admin = User.find_or_initialize_by(email: "admin@library.com")
admin.assign_attributes(
  name: "System Admin",
  password: "Password123!",
  password_confirmation: "Password123!",
  role: :admin,
  status: :active
)
admin.save!
admin.user_profile&.destroy
admin.create_user_profile!(phone: "000-000-0000", address: "Admin Office")

member = User.find_or_initialize_by(email: "member@library.com")
member.assign_attributes(
  name: "Test Member",
  password: "Password123!",
  password_confirmation: "Password123!",
  role: :member,
  status: :active
)
member.save!
member.user_profile&.destroy
member.create_user_profile!(phone: "111-222-3333", address: "Student Residence")

categories = [
  { name: "Computer Science" },
  { name: "Mathematics" },
  { name: "Literature" },
  { name: "History" },
  { name: "Physics" }
]

categories.each do |attrs|
  Category.find_or_create_by!(name: attrs[:name])
end

books_data = [
  {
    title: "Clean Code",
    author: "Robert C. Martin",
    isbn: "9780132350884",
    publisher: "Prentice Hall",
    description: "A practical handbook of software craftsmanship and coding discipline.",
    category: "Computer Science",
    total: 4
  },
  {
    title: "Design Patterns",
    author: "Erich Gamma",
    isbn: "9780201633610",
    publisher: "Addison-Wesley",
    description: "Classic object-oriented design solutions for reusable software architecture.",
    category: "Computer Science",
    total: 3
  },
  {
    title: "The Pragmatic Programmer",
    author: "Andrew Hunt",
    isbn: "9780135957059",
    publisher: "Addison-Wesley",
    description: "Best practices and mindset for becoming an effective and adaptable developer.",
    category: "Computer Science",
    total: 4
  },
  {
    title: "Discrete Mathematics and Its Applications",
    author: "Kenneth Rosen",
    isbn: "9780073383095",
    publisher: "McGraw-Hill",
    description: "Core concepts of logic, sets, combinatorics, and graph theory.",
    category: "Mathematics",
    total: 5
  },
  {
    title: "Calculus",
    author: "James Stewart",
    isbn: "9781285741550",
    publisher: "Cengage Learning",
    description: "Comprehensive introduction to differential and integral calculus.",
    category: "Mathematics",
    total: 3
  },
  {
    title: "A Brief History of Time",
    author: "Stephen Hawking",
    isbn: "9780553380163",
    publisher: "Bantam",
    description: "An accessible overview of cosmology, black holes, and the nature of time.",
    category: "Physics",
    total: 3
  },
  {
    title: "Pride and Prejudice",
    author: "Jane Austen",
    isbn: "9780141439518",
    publisher: "Penguin",
    description: "A classic novel about manners, marriage, and social expectations.",
    category: "Literature",
    total: 2
  },
  {
    title: "1984",
    author: "George Orwell",
    isbn: "9780451524935",
    publisher: "Signet Classics",
    description: "A dystopian novel exploring surveillance, truth, and political power.",
    category: "Literature",
    total: 3
  },
  {
    title: "Sapiens",
    author: "Yuval Noah Harari",
    isbn: "9780062316110",
    publisher: "Harper",
    description: "A narrative history of humankind from early evolution to modern society.",
    category: "History",
    total: 4
  }
]

books_data.each do |book_data|
  category = Category.find_by!(name: book_data[:category])
  book = Book.find_or_initialize_by(isbn: book_data[:isbn])
  book.assign_attributes(
    title: book_data[:title],
    author: book_data[:author],
    publisher: book_data[:publisher],
    description: book_data[:description],
    category: category,
    total_copies: book_data[:total],
    available_copies: book_data[:total]
  )
  book.save!
end

# Keep two books unavailable for borrow testing.
unavailable_isbns = ["9780201633610", "9780141439518"]
Book.where(isbn: unavailable_isbns).find_each do |book|
  book.update!(available_copies: 0)
end

# Seed one overdue borrowing for the member account.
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
puts "Admin account: admin@library.com / Password123!"
puts "Member account: member@library.com / Password123!"
puts "Overdue record seeded for member@library.com"
puts "Out-of-stock books: #{unavailable_isbns.join(', ')}"
