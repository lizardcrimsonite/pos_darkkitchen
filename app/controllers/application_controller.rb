class ApplicationController < ActionController::API
  before_action :authorize_request

  private

  def authorize_request
    header = request.headers['Authorization']
    Rails.logger.info "AUTH HEADER: #{header}"

    token = header.split(' ').last if header

    begin
      decoded = JsonWebToken.decode(token)
      @current_user = User.find(decoded["user_id"])
    rescue => e
      Rails.logger.error "AUTH ERROR: #{e.message}"
      render json: { error: 'No autorizado' }, status: :unauthorized
    end
  end
end
