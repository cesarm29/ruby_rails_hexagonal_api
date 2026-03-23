class ApplicationController < ActionController::API
  include JwtAuthenticable

  rescue_from ::Domain::Exceptions::UnauthorizedError do |exception|
    render json: { error: exception.message }, status: :unauthorized
  end
end
