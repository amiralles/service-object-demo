module Service
  class Base
    def initialize(*args, **kwargs)
      @args = args
      @kwargs = kwargs
    end

    # Safe call - returns Result object with success/error information
    def call
      result = perform_call
      Result.new(success: true, result: result)
    rescue StandardError => e
      Result.new(success: false, error: e)
    end

    # Dangerous call - returns result directly or raises exception
    def call!
      perform_call
    end

    # Class-level shorthand for safe call
    def self.call(*args, **kwargs)
      new(*args, **kwargs).call
    end

    # Class-level shorthand for dangerous call
    def self.call!(*args, **kwargs)
      new(*args, **kwargs).call!
    end

    protected

    # Template method to be implemented by subclasses.
    # The service logic goes here.
    def perform_call
      raise NotImplementedError, "#{self.class} must implement #perform_call"
    end

    attr_reader :args, :kwargs
  end
end
