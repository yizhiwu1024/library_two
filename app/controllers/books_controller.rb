class BooksController < ApplicationController
  def index
    @query = params[:q]
    @books = Book.includes(:category).search(@query).order(title: :asc)
  end

  def show
    @book = Book.includes(:category).find(params[:id])
  end
end

