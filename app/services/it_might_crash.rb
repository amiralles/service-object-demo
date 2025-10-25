class ItMightCrash < Service::Base
  def initialize(seed: nil)
    super()
    @random_generator = seed ? Random.new(seed) : Random.new
  end

  protected

  def perform_call
    return "You Rock!" if random_number.even?

    raise StandardError, "Busted :/"
  end

  private

  def random_number = random_generator.rand(100)

  attr_reader :random_generator
end
