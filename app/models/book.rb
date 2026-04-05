class Book < ApplicationRecord
  belongs_to :category

  has_one_attached :cover_image


  has_many :borrowings, dependent: :restrict_with_error
  has_many :users, through: :borrowings

  validates :title, :author, :isbn, :description, presence: true
  validates :isbn, uniqueness: true
  validates :total_copies, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :available_copies, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validate :available_within_total

  scope :search, lambda { |term|
    return all if term.blank?

    pattern = "%#{sanitize_sql_like(term)}%"
    where("title LIKE :pattern OR author LIKE :pattern OR isbn LIKE :pattern", pattern: pattern)
  }

  def available_for_borrow?
    available_copies.positive?
  end

  private

  def available_within_total
    return if available_copies.nil? || total_copies.nil?
    return if available_copies <= total_copies

    errors.add(:available_copies, "must be less than or equal to total copies")
  end
end

