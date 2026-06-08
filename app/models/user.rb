class User < ApplicationRecord
  validates :name, presence: true
  validates :address, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
  has_many :posts, foreign_key: "user_id", dependent: :destroy
end