module Api
  class OrdersController < ApplicationController
    before_action :authorize_request

    def index
      orders = Order.includes(:order_items, :payment).all
      render json: orders
    end

    def create
      ActiveRecord::Base.transaction do
        order = Order.new(order_params)

        order.order_items.each do |item|
          product = Product.find(item.product_id)

          if product.stock < item.quantity
            render json: { error: "Stock insuficiente para #{product.name}" }, status: :unprocessable_entity
            raise ActiveRecord::Rollback
          end

          product.update!(stock: product.stock - item.quantity)
        end

        if order.save
          render json: order, status: :created
        else
          render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
          raise ActiveRecord::Rollback
        end
      end
    end

    # 🔽 AQUÍ VA update_status
    def update_status
      order = Order.find(params[:id])

      unless Order.statuses.keys.include?(params[:status])
        return render json: { error: "Estado inválido" }, status: :unprocessable_entity
      end

      order.update!(status: params[:status])
      render json: order
    end

    private

    def order_params
      params.require(:order).permit(
        :status,
        :channel,
        :customer_id,
        order_items_attributes: [:product_id, :quantity, :price],
        payment_attributes: [:amount, :method]
      )
    end
  end
end
