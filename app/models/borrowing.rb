class Borrowing < ApplicationRecord
  BORROW_DAYS = 10
  RENEW_DAYS = 10
  MAX_RENEWALS = 1

  belongs_to :user
  belongs_to :book

  enum :status, { borrowed: 0, returned: 1, overdue: 2 }

  validates :borrowed_on, :due_on, presence: true
  validates :renewal_count, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validate :due_on_after_borrowed_on
  validate :returned_on_after_borrowed_on
  validate :user_is_active, on: :create
  validate :within_borrowing_limit, on: :create
  validate :book_has_available_copies, on: :create

  before_validation :set_dates, on: :create

  scope :active, -> { where(status: [:borrowed, :overdue]) }

  def renewable?
    borrowed? && renewal_count < MAX_RENEWALS
  end

  def renew!
    unless borrowed?
      errors.add(:base, "Only borrowed records can be renewed")
      return false
    end

    if renewal_count >= MAX_RENEWALS
      errors.add(:base, "Renewal is allowed only once")
      return false
    end

    update(due_on: due_on + RENEW_DAYS.days, renewal_count: renewal_count + 1)
  end

  def return!(date = Date.current)
    return true if returned?

    transaction do
      update!(status: :returned, returned_on: date)
      book.increment!(:available_copies)
    end
  end

  private

  def set_dates
    self.borrowed_on ||= Date.current
    self.due_on ||= borrowed_on + BORROW_DAYS.days
    self.status ||= :borrowed
  end

  def due_on_after_borrowed_on
    return if borrowed_on.blank? || due_on.blank?
    return if due_on >= borrowed_on

    errors.add(:due_on, "must be on or after borrowed date")
  end

  def returned_on_after_borrowed_on
    return if borrowed_on.blank? || returned_on.blank?
    return if returned_on >= borrowed_on

    errors.add(:returned_on, "must be on or after borrowed date")
  end

  def user_is_active
    return if user&.active?

    errors.add(:user, "must be active")
  end

  def within_borrowing_limit
    return unless user&.borrowing_limit_reached?

    errors.add(:base, "Borrowing limit reached (5 books)")
  end

  def book_has_available_copies
    return if book&.available_for_borrow?

    errors.add(:base, "This book is currently unavailable and cannot be borrowed")
  end
end

