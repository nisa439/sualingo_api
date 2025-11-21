class Lesson < ApplicationRecord
  belongs_to :course
  has_many :progresses

  validates :subject, presence: true
end


