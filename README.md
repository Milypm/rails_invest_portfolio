# README

* Ruby version => 3.4.7
* Rails version => 8.0.3

This is just a very basic backend implementation for a Portfolio and Stock application.
There is a Portfolio and a Stock model, along with a StockCollection join model setting a many-to-many association between them.

The Portfolio is responsible of checking the account's funds and detecting if there are enough funds to create a new portfolio,
it also creates the StockCollection instances based on the provided expected_stock_allocation param, and finally it has a rebalance
method to know which Stocks should be sold and which ones should be bought to have a balanced Portfolio based on the portfolio’s allocation.

The Stock is responsible of setting the current_price for a specific stock.

The StockCollection is responsible of retrieving a current_value based on the stock's current_price and the current_stock_shares, which is
needed to accurately rebalance the portfolio.

The PortfoliosController showcase the possible initial workflow actions and methods.
