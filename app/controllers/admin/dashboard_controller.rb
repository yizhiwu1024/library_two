module Admin
  class DashboardController < BaseController
    def index
      @active_borrowings_count = Borrowing.active.count
      @overdue_count = Borrowing.overdue.count
      @weekly_borrowings_count = Borrowing.where("created_at >= ?", 1.week.ago).count
    end
  end
end

