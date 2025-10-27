class CreateStocks < ActiveRecord::Migration[8.0]
  def change
    create_table :stocks do |t|
      t.string :ticker
      t.string :description

      t.timestamps
    end
  end
end
