class Portfolio < ApplicationRecord
  has_many :stock_collections, dependent: :destroy
  has_many :stocks, through: :stock_collections

  before_save :check_funds

  def rebalance
    total_value = stock_collections.sum(&:current_value)
    action_output = nil

    stock_collections.each do |stock_collection|
      desired_value = total_value * stock_collection.expected_stock_allocation
      difference = desired_value - stock_collection.current_value

      if difference > 0
        action_output =  "Buy #{difference / sc.stock.current_price} shares of #{sc.stock.ticker}"
      elsif difference < 0
        action_output = "Sell #{-difference / sc.stock.current_price} shares of #{sc.stock.ticker}"
      else
        action_output = "No action needed for #{sc.stock.ticker}"
      end
    end

    action_output
  end

  def populate_stock_collection(stock, allocation)
    stock_collections.create(
      stock: stock,
      current_stock_shares: (current_account_funds * allocation) / stock.current_price,
      expected_stock_allocation: allocation
    )
  end

  private

  def current_account_funds
    # Normally we would have a class to track cash holdings:
    # funds = AccountFunds.create!
    # funds.current_balance => "3000" || funds.current_balance =>  "0"
    "3000".to_f
  end

  def check_funds
    required_funds = stock_collections.sum do |sc|
      sc.expected_stock_allocation * 1000 # Set a minimum of available 1000 per portfolio funding
    end
    unless current_account_funds > 0 || current_account_funds >= required_funds
      errors.add(:base, "Insufficient funds to create a portfolio")
      throw(:abort)
    end
  end
end
