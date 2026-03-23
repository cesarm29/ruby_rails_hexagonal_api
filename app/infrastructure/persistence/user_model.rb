# frozen_string_literal: true

module Infrastructure
  module Persistence
    class UserModel < ::ApplicationRecord
      self.table_name = "users"

      validates :name, :email, presence: true
      validates :email, uniqueness: true
    end
  end
end
