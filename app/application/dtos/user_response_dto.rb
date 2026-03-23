# frozen_string_literal: true

module Application
  module DTOs
    class UserResponseDTO
      attr_reader :id, :name, :email, :created_at

      def initialize(user)
        @id = user.id
        @name = user.name
        @email = user.email
        @created_at = user.created_at
      end

      def to_h
        {
          id: id,
          name: name,
          email: email,
          created_at: created_at
        }
      end
    end
  end
end
