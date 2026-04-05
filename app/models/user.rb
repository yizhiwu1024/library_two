class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  has_one :user_profile, dependent: :destroy
  has_many :borrowings, dependent: :destroy
  has_many :books, through: :borrowings

  accepts_nested_attributes_for :user_profile, update_only: true

  enum :role, { member: 0, admin: 1 }
  enum :status, { active: 0, suspended: 1 }

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }

  before_validation :normalize_email

  BORROWING_LIMIT = 5

  def borrowing_limit_reached?
    borrowings.where(status: [:borrowed, :overdue]).count >= BORROWING_LIMIT
  end

  def valid_password?(password)
    super || legacy_password_valid?(password)
  rescue NoMethodError
    legacy_password_valid?(password)
  end

  private

  def normalize_email
    self.email = email.to_s.downcase.strip
  end

  def legacy_password_valid?(password)
    return false if password_digest.blank? || password.blank?

    BCrypt::Engine.hash_secret(password.to_s, password_digest.to_s[0, 29]) == password_digest.to_s
  rescue StandardError
    false
  end
end

