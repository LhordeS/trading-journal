class Setup < ApplicationRecord
  has_many :trades
  validates :name, presence: true
  validates :description, presence: true
end
