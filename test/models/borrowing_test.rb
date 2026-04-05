require "test_helper"

class BorrowingTest < ActiveSupport::TestCase
  test "cannot borrow when no available copies" do
	category = Category.create!(name: "TestCat")
	book = Book.create!(
	  title: "Book",
	  author: "Author",
	  isbn: "ISBN-1",
	  description: "desc",
	  total_copies: 1,
	  available_copies: 0,
	  category: category
	)
	user = User.create!(name: "Member", email: "member1@example.com", password: "Password123!", role: :member, status: :active)

	borrowing = Borrowing.new(user: user, book: book)
	assert_not borrowing.valid?
  end
end

