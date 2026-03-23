# frozen_string_literal: true

module Ports
  class UserRepository
    def create(user)
      raise NotImplementedError
    end

    def find_by_id(id)
      raise NotImplementedError
    end

    def find_by_email(email)
      raise NotImplementedError
    end

    def update(user)
      raise NotImplementedError
    end

    def delete(id)
      raise NotImplementedError
    end

    def all
      raise NotImplementedError
    end
  end
end
