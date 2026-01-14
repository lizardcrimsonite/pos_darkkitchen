class Api::ProductsController < ApplicationController
  before_action :set_product, only: [:show, :update, :destroy]

  # GET /api/products
  # Lista todos los productos
  def index
    products = Product.all

    if params[:category_id].present?
      products = products.where(category_id: params[:category_id])
    end

    render json: products
  end


  # GET /api/products/:id
  # Muestra un producto específico
  def show
    render json: @product
  end

  # POST /api/products
  # Crea un nuevo producto
  def create
    product = Product.new(product_params)

    if product.save
      render json: product, status: :created
    else
      render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /api/products/:id
  # Actualiza un producto
  def update
    if @product.update(product_params)
      render json: @product
    else
      render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /api/products/:id
  # Elimina un producto
  def destroy
    @product.destroy
    render json: { message: "Producto eliminado correctamente" }
  end

  private

  # Busca el producto por ID
  def set_product
    @product = Product.find(params[:id])
  end

  # Parámetros permitidos
  def product_params
    params.require(:product).permit(:name, :price, :category_id)
  end
end
