module Admin
  class BorrowingsController < BaseController
    before_action :set_borrowing, only: [:update]

    def index
      @borrowings = Borrowing.includes(:user, :book).order(created_at: :desc)
    end

    def update
      case params[:operation]
      when "return"
        @borrowing.return!
        redirect_to admin_borrowings_path, notice: "Borrowing marked as returned."
      when "mark_overdue"
        @borrowing.update(status: :overdue)
        redirect_to admin_borrowings_path, notice: "Borrowing marked as overdue."
      else
        redirect_to admin_borrowings_path, alert: "Unknown operation."
      end
    rescue ActiveRecord::RecordInvalid => e
      redirect_to admin_borrowings_path, alert: e.record.errors.full_messages.to_sentence
    end

    private

    def set_borrowing
      @borrowing = Borrowing.find(params[:id])
    end
  end
end

