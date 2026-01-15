# app/controllers/api/products_controller.rb
class Api::ProductsController < ApplicationController
  before_action :authorize_request
  before_action :set_product, only: [:show, :update, :destroy]

  # GET /api/products
  def index
    products = Product.includes(:category)

    products = products.where(category_id: params[:category_id]) if params[:category_id]
    products = products.available if params[:available] == "true"

    render json: products
  end

  # GET /api/products/:id
  def show
    render json: @product
  end

  # POST /api/products
  def create
    product = Product.new(product_params)

    if product.save
      render json: product, status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /api/products/:id
  def update
    if @product.update(product_params)
      render json: @product
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /api/products/:id
  def destroy
    @product.destroy
    render json: { message: "Producto eliminado" }
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(
      :name,
      :description,
      :price,
      :cost,
      :stock,
      :sku,
      :available,
      :image_url,
      :category_id
    )
  end
end
