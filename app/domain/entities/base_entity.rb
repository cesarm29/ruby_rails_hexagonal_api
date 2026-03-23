# frozen_string_literal: true

module Domain
  module Entities
    class BaseEntity
      attr_reader :id, :created_at, :updated_at

      def initialize(id: nil, created_at: nil, updated_at: nil)
        @id = id
        @created_at = created_at
        @updated_at = updated_at
      end

      def persisted?
        @id.present?
      end

      def new_record?
        !persisted?
      end
    end
  end
end
