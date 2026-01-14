class Api::CustomersController < ApplicationController

  # GET /api/customers
  # Permite filtrar por nombre y teléfono
  def index
    customers = Customer.all

    if params[:phone].present?
      customers = customers.where("phone ILIKE ?", "%#{params[:phone]}%")
    end

    if params[:name].present?
      customers = customers.where("name ILIKE ?", "%#{params[:name]}%")
    end

    render json: customers, status: :ok
  end

  # GET /api/customers/:id
  def show
    customer = Customer.find_by(id: params[:id])

    if customer
      render json: customer, status: :ok
    else
      render json: { error: "Cliente no encontrado" }, status: :not_found
    end
  end

  # POST /api/customers
  def create
    customer = Customer.new(customer_params)

    if customer.save
      render json: customer, status: :created
    else
      render json: { errors: customer.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  # Strong Parameters: protege los campos permitidos
  def customer_params
    params.require(:customer).permit(:name, :phone, :email, :address)
  end
end
