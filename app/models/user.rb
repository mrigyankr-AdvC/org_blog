class User < ApplicationRecord
  belongs_to :organization
  has_many :blogs

  has_secure_password

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
