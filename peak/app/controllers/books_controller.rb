class BooksController < ApplicationController
  def index
    @query = params[:q]
    @books = Book.includes(:category).search(@query).order(:title)
  end

  def show
    @book = Book.find(params[:id])
    @borrowed_count = @book.total_copies - @book.available_copies
  end
end

