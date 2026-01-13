module Api
  class OrdersController < ApplicationController
    before_action :authorize_request

    def index
      orders = Order.includes(:order_items, :payment).all
      render json: orders
    end

    def create
      order = Order.new(order_params)

      if order.save
        render json: order, status: :created
      else
        render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def order_params
      params.require(:order).permit(
        :status,
        :channel,
        :total,
        :customer_id,
        order_items_attributes: [:product_id, :name, :quantity, :price],
        payment_attributes: [:amount, :method]
      )
    end
  end
end
