# Service Objects Demo

A simple Rails app demonstrating how to implement and use the
**Service Object** pattern without introducing additional libraries.

## Usage

The only thing you have to do is to inherit from `Service::Base`
and implement the `perform_call` method:

```ruby
class ItMightCrash < Service::Base
  def initialize(seed: nil)
    super()
    @random_generator = seed ? Random.new(seed) : Random.new
  end

  protected

  def perform_call
    # Your business logic goes here.
    return "You Rock!" if random_number.even?

    raise StandardError, "Busted :/"
  end

  private

  def random_number = random_generator.rand(100)

  attr_reader :random_generator
end
```

### Calling Services

**Safe call** - Returns a Result object:
```ruby
result = ItMightCrash.call(seed: 42)

if result.success?
  puts result.result  # "You Rock!"
else
  puts result.error.message  # "Busted :/"
end
```

**Dangerous call** - returns the value or raise an exception:
```ruby
begin
  result = ItMightCrash.call!(seed: 42)
  puts result  # "You Rock!"
rescue StandardError => e
  puts e.message  # "Busted :/"
end
```

## Running the Demo

```bash
bin/rails server
```

Visit `http://localhost:3000` to see the interactive demo.
