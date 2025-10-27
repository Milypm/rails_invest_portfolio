class StockCollection < ApplicationRecord
  belongs_to :portfolio
  belongs_to :stock

  def current_value
    stock.current_price * self.current_stock_shares
  end
end
