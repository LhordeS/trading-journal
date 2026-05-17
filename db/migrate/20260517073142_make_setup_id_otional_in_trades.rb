class MakeSetupIdOtionalInTrades < ActiveRecord::Migration[8.1]
  def change
    change_column_null :trades, :setup_id, true
  end
end
