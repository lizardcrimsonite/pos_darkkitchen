module Api
  class OrdersController < ApplicationController
    before_action :authorize_request
    before_action :set_order, only: [:update_status]

    # ============================
    # GET /api/orders
    # ============================
    def index
      orders = Order.includes(:order_items, :payment, :customer)
      render json: orders
    end

    # ============================
    # GET /api/orders/kitchen
    # ============================
    def kitchen
      orders = Order
        .where(status: [:pending, :preparing])
        .includes(:order_items, :customer)
        .order(created_at: :asc)

      render json: orders
    end

    # ============================
    # POST /api/orders
    # ============================
    def create
      ActiveRecord::Base.transaction do
        order = Order.new(order_params)

        if order.order_items.empty?
          render json: { error: "El pedido debe tener productos" }, status: :unprocessable_entity
          raise ActiveRecord::Rollback
        end

        products = Product.where(id: order.order_items.map(&:product_id)).index_by(&:id)

        order.order_items.each do |item|
          product = products[item.product_id]

          if product.stock < item.quantity
            render json: { error: "Stock insuficiente para #{product.name}" }, status: :unprocessable_entity
            raise ActiveRecord::Rollback
          end
        end

        if order.save
          order.order_items.each do |item|
            product = products[item.product_id]
            product.update!(stock: product.stock - item.quantity)
          end

          render json: order, status: :created
        else
          render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
          raise ActiveRecord::Rollback
        end
      end
    end

    # ============================
    # PATCH /api/orders/:id/update_status
    # ============================
    def update_status
      unless Order.statuses.keys.include?(params[:status])
        return render json: { error: "Estado inválido" }, status: :unprocessable_entity
      end

      @order.update!(status: params[:status])
      render json: @order
    end

    private

    def set_order
      @order = Order.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Pedido no encontrado" }, status: :not_found
    end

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
