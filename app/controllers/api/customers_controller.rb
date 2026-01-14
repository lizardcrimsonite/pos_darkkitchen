class Api::CustomersController < ApplicationController
  before_action :authorize_request

  def index
    customers = Customer.all

    customers = customers.where("phone ILIKE ?", "%#{params[:phone]}%") if params[:phone].present?
    customers = customers.where("name ILIKE ?", "%#{params[:name]}%") if params[:name].present?

    render json: customers
  end

  def show
    customer = Customer.find(params[:id])
    render json: customer
  end

  def create
    customer = Customer.new(customer_params)

    if customer.save
      render json: customer, status: :created
    else
      render json: { errors: customer.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    customer = Customer.find(params[:id])

    if customer.update(customer_params)
      render json: customer
    else
      render json: { errors: customer.errors.full_messages }, status: :unprocessable_entity
    end
  end
  # DELETE /api/customers/:id
  def destroy
    customer = Customer.find(params[:id])
    customer.destroy

    render json: { message: "Cliente eliminado correctamente" }
  end

  private

  def customer_params
    params.require(:customer).permit(:name, :phone, :email, :address)
  end
end
