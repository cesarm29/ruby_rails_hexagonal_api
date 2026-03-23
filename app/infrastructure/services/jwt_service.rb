# frozen_string_literal: true

module Infrastructure
  module Services
    class JwtService
      ALGORITHM = 'HS256'
      EXPIRATION_TIME = 24.hours

      def self.encode(payload)
        payload_with_exp = payload.merge(exp: (Time.current + EXPIRATION_TIME).to_i)
        JWT.encode(payload_with_exp, secret_key, ALGORITHM)
      end

      def self.decode(token)
        JWT.decode(token, secret_key, true, { algorithm: ALGORITHM }).first
      rescue JWT::ExpiredSignature
        raise Domain::Exceptions::UnauthorizedError, "Token expirado"
      rescue JWT::DecodeError, JWT::VerificationError
        raise Domain::Exceptions::UnauthorizedError, "Token inválido"
      end

      private

      def self.secret_key
        Rails.application.secret_key_base
      end
    end
  end
end
