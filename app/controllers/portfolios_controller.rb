class PortfoliosController < ApplicationController
  def new; end # GET /portfolios/new - display form to create a new portfolio

  def create
    begin
      @portfolio = Portfolio.new(portfolio_params)
      @portfolio.save
      create_stock_collections(@portfolio, portfolio_params[:expected_stock_allocation])
      redirect_to @portfolio, notice: "Portfolio was successfully created."
    rescue StandardError => e
      flash.now[:alert] = "Error creating portfolio: #{e.message}"
      render :new
    end
  end

  def show
    @portfolio = Portfolio.find(params[:id])
    @rebalance = @portfolio.rebalance # Let the user know what to buy/sell or if no action is needed, this can also be implemented as a separate action
    @stock_collections = @portfolio.stock_collections.includes(:stock)
  end

  private

  # The params could be something like:
  # {
  #   "portfolio" => {
  #     "name" => "Apple & Google investments",
  #     "expected_stock_allocation" => {
  #       "AAPL" => "0.4",
  #       "GOOGL" => "0.6"
  #     }
  #   }
  # }

  def portfolio_params
    params.require(:portfolio).permit(:name, :expected_stock_allocation)
  end

  def create_stock_collections(portfolio, expected_allocations)
    expected_allocations.each do |ticker, allocation|
      stock = Stock.find_by(ticker: ticker)
      next unless stock

      portfolio.populate_stock_collection(stock, allocation.to_f)
    end
  end
end
