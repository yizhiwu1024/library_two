module Admin
  class DashboardController < BaseController
    def index
      @active_borrowings = Borrowing.where(status: [:borrowed, :overdue]).count
      @overdue_borrowings = Borrowing.where(status: :overdue).count
      @this_week_borrowings = Borrowing.where("created_at >= ?", 1.week.ago).count
    end
  end
end

