class Stock < ApplicationRecord
  has_many :stock_collections
  has_many :potfolios, through: :stock_collections

  TICKER_PRICES = {
    "AAPL" => 50.0,
    "GOOGL" => 200.0,
    "AMZN" => 100.0,
    "MSFT" => 50.0
  }

  def current_price
    TICKER_PRICES[self.ticker || "GOOGL"]
    # TODO: Integrate with a real stock price API to fetch real-time data (i.e. Finnhub)
    # finnhub_client = FinnhubRuby::DefaultApi.new
    # finnhub_client.quote(self.ticker).c
  end
end
