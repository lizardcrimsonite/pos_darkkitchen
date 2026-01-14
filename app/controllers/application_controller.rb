class ApplicationController < ActionController::API
  before_action :authorize_request

  private

  def authorize_request
    header = request.headers["Authorization"]
    Rails.logger.info "AUTH HEADER: #{header}"

    if header.nil?
      render json: { error: "Token no enviado" }, status: :unauthorized
      return
    end

    token = header.split(" ").last
    decoded = JsonWebToken.decode(token)

    Rails.logger.info "DECODED TOKEN: #{decoded}"

    if decoded.nil?
      render json: { error: "Token inválido" }, status: :unauthorized
      return
    end

    @current_user = User.find(decoded["user_id"])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Usuario no encontrado" }, status: :unauthorized
  end
end
