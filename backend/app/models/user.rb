class User < ApplicationRecord
  has_many :user_tours, dependent: :destroy
end
