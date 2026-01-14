class Customer < ApplicationRecord
  has_many :orders
  validates :email, uniqueness: true, allow_nil: true
  validates :phone, uniqueness: true, allow_nil: true
end
