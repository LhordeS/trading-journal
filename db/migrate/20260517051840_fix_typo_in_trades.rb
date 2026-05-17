class FixTypoInTrades < ActiveRecord::Migration[8.1]
  def change
    rename_column :trades, :drection, :direction
  end
end
