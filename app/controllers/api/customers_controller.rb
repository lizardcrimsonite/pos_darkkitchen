class Api::CustomersController < ApplicationController
  before_action :authorize_request

  # GET /api/customers
  def index
    customers = Customer.all

    if params[:phone].present?
      customers = customers.where("phone ILIKE ?", "%#{params[:phone]}%")
    end

    if params[:name].present?
      customers = customers.where("name ILIKE ?", "%#{params[:name]}%")
    end

    render json: customers
  end

  # GET /api/customers/:id
  def show
    customer = Customer.find(params[:id])
    render json: customer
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

  # Strong parameters para seguridad
  def customer_params
    params.require(:customer).permit(:name, :phone, :email, :address)
  end
end
