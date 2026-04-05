module Admin
  class BorrowingsController < BaseController
    before_action :set_borrowing, only: [:update]

    def index
      @borrowings = Borrowing.includes(:user, :book).order(created_at: :desc)
    end

    def update
      action_name = params[:borrowing_action]

      case action_name
      when "mark_overdue"
        @borrowing.update(status: :overdue)
      when "mark_borrowed"
        @borrowing.update(status: :borrowed)
      when "mark_returned"
        @borrowing.return!
      else
        redirect_to admin_borrowings_path, alert: "Unsupported borrowing action."
        return
      end

      redirect_to admin_borrowings_path, notice: "Borrowing updated."
    rescue ActiveRecord::RecordInvalid => e
      message = e.record&.errors&.full_messages&.to_sentence.presence || e.message
      redirect_to admin_borrowings_path, alert: message
    end

    private

    def set_borrowing
      @borrowing = Borrowing.find(params[:id])
    end
  end
end

