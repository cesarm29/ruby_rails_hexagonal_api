# frozen_string_literal: true

module JwtAuthenticable
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_jwt!, except: [:create, :login]
  end

  private

  def authenticate_jwt!
    token = extract_token_from_header
    raise ::Domain::Exceptions::UnauthorizedError, "Missing token" unless token

    begin
      @decoded_token = ::Infrastructure::Services::JwtService.decode(token)
    rescue ::Domain::Exceptions::UnauthorizedError => e
      render json: { error: e.message }, status: :unauthorized
    end
  end

  def extract_token_from_header
    header = request.headers['Authorization']
    return nil unless header

    # Espera formato: "Bearer <token>"
    parts = header.split(' ')
    parts[1] if parts[0]&.downcase == 'bearer' && parts[1]
  end

  def current_user_id
    @decoded_token&.dig('user_id')
  end
end
