class Editor < ApplicationRecord
  validates :name, presence: true

  has_many :post_editors, dependent: :destroy
  has_many :posts, through: :post_editors
end