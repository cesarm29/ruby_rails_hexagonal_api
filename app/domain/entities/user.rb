# frozen_string_literal: true

module Domain
  module Entities
    class User < BaseEntity
      attr_reader :name, :email, :password_digest

      def initialize(name:, email:, password_digest: nil, id: nil, created_at: nil, updated_at: nil)
        super(id: id, created_at: created_at, updated_at: updated_at)
        @name = name
        @email = email
        @password_digest = password_digest
      end

      def self.create(name:, email:, password_digest:)
        new(name: name, email: email, password_digest: password_digest)
      end
    end
  end
end
