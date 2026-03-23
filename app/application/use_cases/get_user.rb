# frozen_string_literal: true

module Application
  module UseCases
    class GetUser
      def initialize(user_repository)
        @user_repository = user_repository
      end

      def call(user_id)
        user = @user_repository.find_by_id(user_id)
        raise Domain::Exceptions::NotFoundError, "User not found" unless user

        DTOs::UserResponseDTO.new(user)
      end
    end
  end
end
