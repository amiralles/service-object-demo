module Service
  class Result
    attr_reader :result, :error

    def initialize(success:, result: nil, error: nil)
      @success = success
      @result = result
      @error = error
    end

    def success?
      @success
    end

    def failure?
      !@success
    end

    # Alternative names for convenience
    alias_method :value, :result
    alias_method :error?, :failure?
  end
end
