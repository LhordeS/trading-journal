class Trade < ApplicationRecord
  belongs_to :setup, optional: true
  validates :date, presence: true
  validates :ticker, presence: true
  validates :direction, presence: true, inclusion: { in: %w[long short] }
  validates :entry_price, presence: true
  validates :exit_price, presence: true
end
