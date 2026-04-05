class UserProfile < ApplicationRecord
  belongs_to :user

  validates :phone, length: { maximum: 30 }, allow_blank: true
  validates :address, length: { maximum: 255 }, allow_blank: true
end

