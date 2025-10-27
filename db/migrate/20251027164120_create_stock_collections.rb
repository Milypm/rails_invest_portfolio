class CreateStockCollections < ActiveRecord::Migration[8.0]
  def change
    create_table :stock_collections do |t|
      t.references :portfolio, foreign_key: true
      t.references :stock, foreign_key: true
      t.decimal :current_stock_shares, default: 0
      t.decimal :expected_stock_allocation, default: 0

      t.timestamps
    end
  end
end
