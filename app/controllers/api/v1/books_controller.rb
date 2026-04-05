module Api
  module V1
    class BooksController < BaseController
      before_action :authenticate_api_user!
      before_action :set_book, only: [:show]

      def index
        books = Book.includes(:category).search(params[:q]).order(:title)
        render json: { books: books.map { |book| serialize_book(book) } }, status: :ok
      end

      def show
        render json: { book: serialize_book(@book) }, status: :ok
      end

      private

      def set_book
        @book = Book.includes(:category).find(params[:id])
      end
    end
  end
end

