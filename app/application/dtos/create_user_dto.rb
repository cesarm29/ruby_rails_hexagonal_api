# frozen_string_literal: true

module Application
  module DTOs
    class CreateUserDTO
      attr_reader :name, :email, :password

      def initialize(name:, email:, password:)
        @name = name
        @email = email
        @password = password
      end

      def valid?
        name.present? && email.present? && password.present?
      end
    end
  end
end
