# frozen_string_literal: true

module Application
  module UseCases
    class CreateUser
      def initialize(user_repository)
        @user_repository = user_repository
      end

      def call(create_user_dto)
        raise Domain::Exceptions::ValidationError, "Invalid user data" unless create_user_dto.valid?

        existing_user = @user_repository.find_by_email(create_user_dto.email)
        raise Domain::Exceptions::ConflictError, "Email already exists" if existing_user

        password_digest = BCrypt::Password.create(create_user_dto.password)
        user = Domain::Entities::User.create(
          name: create_user_dto.name,
          email: create_user_dto.email,
          password_digest: password_digest
        )

        created_user = @user_repository.create(user)
        DTOs::UserResponseDTO.new(created_user)
      end
    end
  end
end
