class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_one :payment, dependent: :destroy
  has_one :delivery

  accepts_nested_attributes_for :order_items
  accepts_nested_attributes_for :payment

  enum :status, {
    pending: 0,
    preparing: 1,
    ready: 2,
    delivered: 3,
    cancelled: 4
  }
end
