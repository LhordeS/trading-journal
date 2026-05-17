class TradesController < ApplicationController
  def index
    @trades = Trade.all
    @trade = Trade.new
  end

  def create
    Rails.logger.debug trade_params.inspect
    @trade = Trade.new(trade_params)
    Rails.logger.debug @trade.errors.full_messages.inspect
    @trade = Trade.new(trade_params)
    if @trade.save
      redirect_to trades_path
    else
      @trades = Trade.all
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @trade = Trade.find(params[:id])
    @trade.destroy
    redirect_to trades_path, status: :see_other
  end

  private

  def trade_params
    params.require(:trade).permit(:date, :ticker, :direction, :entry_price, :exit_price, :notes)
  end
end
