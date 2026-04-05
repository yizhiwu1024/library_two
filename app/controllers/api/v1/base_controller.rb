module Api
  module V1
    class BaseController < ApplicationController
      skip_forgery_protection

      private

      def authenticate_api_user!
        return if current_user.present?

        render json: { error: "Authentication required." }, status: :unauthorized
      end

      def authenticate_api_member!
        authenticate_api_user!
        return if performed?
        return if current_user&.member?

        render json: { error: "Member access only." }, status: :forbidden
      end

      def serialize_user(user)
        {
          id: user.id,
          name: user.name,
          email: user.email,
          role: user.role,
          status: user.status
        }
      end

      def serialize_book(book)
        {
          id: book.id,
          title: book.title,
          author: book.author,
          isbn: book.isbn,
          publisher: book.publisher,
          published_on: book.published_on,
          description: book.description,
          total_copies: book.total_copies,
          available_copies: book.available_copies,
          borrowed_count: book.total_copies - book.available_copies,
          cover_image_url: cover_image_url_for(book),
          category: {
            id: book.category.id,
            name: book.category.name
          }
        }
      end

      def serialize_borrowing(borrowing)
        {
          id: borrowing.id,
          status: borrowing.status,
          borrowed_on: borrowing.borrowed_on,
          due_on: borrowing.due_on,
          returned_on: borrowing.returned_on,
          renewal_count: borrowing.renewal_count,
          book: {
            id: borrowing.book.id,
            title: borrowing.book.title,
            isbn: borrowing.book.isbn
          }
        }
      end

      def cover_image_url_for(book)
        return rails_blob_url(book.cover_image, only_path: false) if book.cover_image.attached?

        helpers.asset_path("books/default-cover.svg")
      end
    end
  end
end

