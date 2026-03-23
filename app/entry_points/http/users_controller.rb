# frozen_string_literal: true

module EntryPoints
  module Http
    class UsersController
      def initialize(rails_controller = nil)
        @rails_controller = rails_controller
        @user_repository = Infrastructure::Adapters::ActiveRecordUserRepository.new
      end

      def create(params, render_proc)
        dto = Application::DTOs::CreateUserDTO.new(
          name: params[:name],
          email: params[:email],
          password: params[:password]
        )

        use_case = Application::UseCases::CreateUser.new(@user_repository)
        result = use_case.call(dto)

        render_proc.call(json: result.to_h, status: :created)
      rescue Domain::Exceptions::ValidationError => e
        render_proc.call(json: { error: e.message }, status: :unprocessable_entity)
      rescue Domain::Exceptions::ConflictError => e
        render_proc.call(json: { error: e.message }, status: :conflict)
      end

      def show(params, render_proc)
        use_case = Application::UseCases::GetUser.new(@user_repository)
        result = use_case.call(params[:id])

        render_proc.call(json: result.to_h, status: :ok)
      rescue Domain::Exceptions::NotFoundError => e
        render_proc.call(json: { error: e.message }, status: :not_found)
      end
    end
  end
end
