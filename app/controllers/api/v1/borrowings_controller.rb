module Api
  module V1
    class BorrowingsController < BaseController
      before_action :authenticate_api_member!
      before_action :set_borrowing, only: [:renew, :return_book]

      def index
        borrowings = current_user.borrowings.includes(book: :category).order(created_at: :desc)
        render json: { borrowings: borrowings.map { |borrowing| serialize_borrowing(borrowing) } }, status: :ok
      end

      def create
        book = Book.find(params[:book_id])
        borrowing = current_user.borrowings.build(book: book)

        if borrowing.save
          book.decrement!(:available_copies)
          render json: {
            message: "Book borrowed successfully. Due in 10 days.",
            borrowing: serialize_borrowing(borrowing)
          }, status: :created
        else
          render json: { errors: borrowing.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def renew
        if @borrowing.renew!
          render json: {
            message: "Borrowing renewed for 10 more days.",
            borrowing: serialize_borrowing(@borrowing)
          }, status: :ok
        else
          render json: { errors: @borrowing.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def return_book
        @borrowing.return!
        render json: {
          message: "Book returned successfully.",
          borrowing: serialize_borrowing(@borrowing)
        }, status: :ok
      rescue ActiveRecord::RecordInvalid => e
        message = e.record&.errors&.full_messages&.to_sentence.presence || e.message
        render json: { errors: [message] }, status: :unprocessable_entity
      end

      private

      def set_borrowing
        @borrowing = current_user.borrowings.find(params[:id])
      end
    end
  end
end

