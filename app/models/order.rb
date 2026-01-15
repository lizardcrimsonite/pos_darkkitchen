class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_one :payment, dependent: :destroy
  has_one :delivery, dependent: :destroy

  accepts_nested_attributes_for :order_items, allow_destroy: true
  accepts_nested_attributes_for :payment

  enum :status, {
    pending: 0,
    preparing: 1,
    ready: 2,
    delivered: 3,
    cancelled: 4
  }

  # Validaciones
  validates :order_items, presence: true
  validates :total, numericality: { greater_than_or_equal_to: 0 }

  # Calcular total antes de guardar
  before_validation :calculate_total

  private

  def calculate_total
    self.total = order_items.sum { |item| item.quantity * item.price }
  end
end
