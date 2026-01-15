class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  # Validaciones
  validates :quantity, numericality: { greater_than: 0 }
  validates :price, numericality: { greater_than_or_equal_to: 0 }

  # Validar stock antes de guardar
  validate :check_stock

  # Descontar stock después de crear
  after_create :reduce_product_stock

  private

  def check_stock
    return if product.nil?

    if product.stock < quantity
      errors.add(:quantity, "Stock insuficiente para #{product.name}")
    end
  end

  def reduce_product_stock
    product.update!(stock: product.stock - quantity)
  end
end
