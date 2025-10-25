class DemosController < ApplicationController
  before_action :update_seed

  def index; end

  def safe_call
    result = ItMightCrash.call(seed: @seed)

    if result.success?
      flash[:notice] = "#{result.result}"
    else
      flash[:error] = "#{result.error.message}"
    end

    redirect_to root_path
  end

  private

  def update_seed
    @seed = (1..1000).to_a.sample
  end
end
