# frozen_string_literal: true

module Domain
  module Exceptions
    class BaseException < StandardError
      def initialize(message = nil)
        super(message)
      end
    end

    class NotFoundError < BaseException; end
    class ValidationError < BaseException; end
    class UnauthorizedError < BaseException; end
    class ConflictError < BaseException; end
  end
end
