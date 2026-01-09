class Organization < ApplicationRecord
  has_many :users
  has_many :blogs

  validates :name, presence: true, uniqueness: true
end
