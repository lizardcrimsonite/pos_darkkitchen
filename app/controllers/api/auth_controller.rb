class Api::AuthController < ApplicationController
  skip_before_action :authorize_request, only: [:login]

  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(
        user_id: user.id,
        role: user.role.name
      )

      render json: {
        token: token,
        user: {
          id: user.id,
          name: user.name,
          role: user.role.name
        }
      }
    else
      render json: { error: "Credenciales inválidas" }, status: :unauthorized
    end
  end
end
