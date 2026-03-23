# frozen_string_literal: true

module Application
  module UseCases
    class Login
      def initialize(user_repository)
        @user_repository = user_repository
      end

      def call(login_dto)
        raise Domain::Exceptions::ValidationError, "Invalid login data" unless login_dto.valid?

        user = @user_repository.find_by_email(login_dto.email)
        raise Domain::Exceptions::UnauthorizedError, "Invalid email or password" unless user

        unless BCrypt::Password.new(user.password_digest) == login_dto.password
          raise Domain::Exceptions::UnauthorizedError, "Invalid email or password"
        end

        token = Infrastructure::Services::JwtService.encode(user_id: user.id, email: user.email)
        DTOs::LoginResponseDTO.new(token, user)
      end
    end
  end
end
