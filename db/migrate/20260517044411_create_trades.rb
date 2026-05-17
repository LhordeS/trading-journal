class CreateTrades < ActiveRecord::Migration[8.1]
  def change
    create_table :trades do |t|
      t.datetime :date
      t.string :ticker
      t.string :drection
      t.float :entry_price
      t.float :exit_price
      t.text :notes
      t.references :setup, null: false, foreign_key: true

      t.timestamps
    end
  end
end
