class BorrowingsController < ApplicationController
  before_action :require_login
  before_action :ensure_member
  before_action :set_borrowing, only: [:renew, :return_book]

  def index
    @borrowings = current_user.borrowings.includes(:book).order(created_at: :desc)
  end

  def create
    book = Book.find(params[:book_id])
    borrowing = current_user.borrowings.build(book: book)

    if borrowing.save
      book.decrement!(:available_copies)
      redirect_to borrowings_path, notice: "Book borrowed successfully. Due in 10 days."
    else
      redirect_to book_path(book), alert: borrowing.errors.full_messages.to_sentence
    end
  end

  def renew
    if @borrowing.renew!
      redirect_to borrowings_path, notice: "Borrowing renewed for 10 more days."
    else
      redirect_to borrowings_path, alert: @borrowing.errors.full_messages.to_sentence.presence || "Unable to renew."
    end
  end

  def return_book
    @borrowing.return!
    redirect_to borrowings_path, notice: "Book returned successfully."
  rescue ActiveRecord::RecordInvalid => e
    message = e.record&.errors&.full_messages&.to_sentence.presence || e.message
    redirect_to borrowings_path, alert: message
  end

  private

  def ensure_member
    return unless current_user&.admin?

    redirect_to root_path, alert: "Admins cannot create or modify borrowing records directly."
  end

  def set_borrowing
    @borrowing = current_user.borrowings.find(params[:id])
  end
end

