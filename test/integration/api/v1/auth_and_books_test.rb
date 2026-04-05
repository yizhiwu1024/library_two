require "test_helper"

class Api::V1::AuthAndBooksTest < ActionDispatch::IntegrationTest
  setup do
	@category = Category.create!(name: "API Category")
	@book = Book.create!(
	  title: "API Book",
	  author: "API Author",
	  isbn: "API-ISBN-001",
	  description: "API desc",
	  total_copies: 2,
	  available_copies: 2,
	  category: @category
	)
  end

  test "sign up and list books" do
	post "/api/v1/auth/sign_up", params: {
	  user: {
		name: "Api User",
		email: "apiuser@example.com",
		password: "Password123!",
		password_confirmation: "Password123!"
	  }
	}
	assert_response :created

	get "/api/v1/books"
	assert_response :success
	body = JSON.parse(response.body)
	assert_equal 1, body["books"].length
  end
end

