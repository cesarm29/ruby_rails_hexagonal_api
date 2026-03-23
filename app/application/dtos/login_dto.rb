# frozen_string_literal: true

module Application
  module DTOs
    class LoginDTO
      attr_reader :email, :password

      def initialize(email:, password:)
        @email = email
        @password = password
      end

      def valid?
        email.present? && password.present?
      end
    end
  end
end
