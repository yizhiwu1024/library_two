class Subscription < ApplicationRecord
  enum :status, { pending: 0, confirmed: 1 }

  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  before_validation :normalize_email

  def confirm!
    update!(status: :confirmed, confirmed_at: Time.current)
  end

  private

  def normalize_email
    self.email = email.to_s.downcase.strip
  end
end

