class User < ApplicationRecord
  has_secure_password

  has_many :progresses
  has_many :lessons, through: :progresses

  has_and_belongs_to_many :badges
end

