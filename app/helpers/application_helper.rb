module ApplicationHelper
  def book_cover_image_asset(book)
	filename = book.image_name.presence || "default-cover.svg"
	"books/#{filename}"
  end
end
