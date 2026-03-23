# frozen_string_literal: true

module Api
  module V1
    class UsersController < ::ApplicationController
      before_action :initialize_user_repository

      def create
        dto = ::Application::DTOs::CreateUserDTO.new(
          name: params[:name],
          email: params[:email],
          password: params[:password]
        )

        use_case = ::Application::UseCases::CreateUser.new(@user_repository)
        result = use_case.call(dto)

        render json: result.to_h, status: :created
      rescue ::Domain::Exceptions::ValidationError => e
        render json: { error: e.message }, status: :unprocessable_entity
      rescue ::Domain::Exceptions::ConflictError => e
        render json: { error: e.message }, status: :conflict
      end

      def login
        dto = ::Application::DTOs::LoginDTO.new(
          email: params[:email],
          password: params[:password]
        )

        use_case = ::Application::UseCases::Login.new(@user_repository)
        result = use_case.call(dto)

        render json: result.to_h, status: :ok
      rescue ::Domain::Exceptions::ValidationError => e
        render json: { error: e.message }, status: :unprocessable_entity
      rescue ::Domain::Exceptions::UnauthorizedError => e
        render json: { error: e.message }, status: :unauthorized
      end

      def show
        use_case = ::Application::UseCases::GetUser.new(@user_repository)
        result = use_case.call(params[:id])

        render json: result.to_h, status: :ok
      rescue ::Domain::Exceptions::NotFoundError => e
        render json: { error: e.message }, status: :not_found
      end

      private

      def initialize_user_repository
        @user_repository = ::Infrastructure::Adapters::ActiveRecordUserRepository.new
      end
    end
  end
end
