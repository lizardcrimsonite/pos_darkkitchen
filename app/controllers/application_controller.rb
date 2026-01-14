class ApplicationController < ActionController::API
  before_action :authorize_request

  attr_reader :current_user

  private

  def authorize_request
    header = request.headers["Authorization"]

    unless header&.start_with?("Bearer ")
      render json: { error: "Token no enviado o malformado" }, status: :unauthorized
      return
    end

    token = header.split(" ").last
    decoded = JsonWebToken.decode(token)

    if decoded.nil?
      render json: { error: "Token inválido o expirado" }, status: :unauthorized
      return
    end

    @current_user = User.find_by(id: decoded["user_id"])

    if @current_user.nil?
      render json: { error: "Usuario no encontrado" }, status: :unauthorized
    end
  end
end
