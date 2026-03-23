# frozen_string_literal: true

module Application
  module DTOs
    class LoginResponseDTO
      attr_reader :token, :user, :expires_at

      def initialize(token, user)
        @token = token
        @user = user
        @expires_at = (Time.current + 24.hours).iso8601
      end

      def to_h
        {
          token: token,
          expires_at: expires_at,
          user: {
            id: user.id,
            name: user.name,
            email: user.email
          }
        }
      end
    end
  end
end
