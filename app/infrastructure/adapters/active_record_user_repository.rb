# frozen_string_literal: true

module Infrastructure
  module Adapters
    class ActiveRecordUserRepository < Ports::UserRepository
      def create(user)
        user_model = Infrastructure::Persistence::UserModel.create!(
          name: user.name,
          email: user.email,
          password_digest: user.password_digest
        )
        to_entity(user_model)
      end

      def find_by_id(id)
        user_model = Infrastructure::Persistence::UserModel.find_by(id: id)
        to_entity(user_model) if user_model
      end

      def find_by_email(email)
        user_model = Infrastructure::Persistence::UserModel.find_by(email: email)
        to_entity(user_model) if user_model
      end

      def update(user)
        user_model = Infrastructure::Persistence::UserModel.find(user.id)
        user_model.update!(
          name: user.name,
          email: user.email
        )
        to_entity(user_model)
      end

      def delete(id)
        Infrastructure::Persistence::UserModel.destroy(id)
      end

      def all
        Infrastructure::Persistence::UserModel.all.map { |user_model| to_entity(user_model) }
      end

      private

      def to_entity(user_model)
        return nil unless user_model

        Domain::Entities::User.new(
          id: user_model.id,
          name: user_model.name,
          email: user_model.email,
          password_digest: user_model.password_digest,
          created_at: user_model.created_at,
          updated_at: user_model.updated_at
        )
      end
    end
  end
end
