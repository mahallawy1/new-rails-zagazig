class User < ApplicationRecord
  # validations to ensure data integrity and consistency
  validates :name, :DOB, :email, :phone_number, presence: true
  validates :email, uniqueness: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP, message: "is not a valid email address" }
end