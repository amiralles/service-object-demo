# Service Objects Demo

A simple Rails app demonstrating how to implement and use the
**Service Object** pattern without introducing additional libraries.

## Usage

The only thing you have to do is to inherit from `Service::Base`
and implement the `perform_call` and `initialize` methods.

This is how the **Service Object** from the demo looks:

```ruby
# demo-service-objects/app/services/it_might_crash.rb
class ItMightCrash < Service::Base
  def initialize(seed: nil)
    # Service initialization code goes here.

    super()
    @random_generator = seed ? Random.new(seed) : Random.new
  end

  def perform_call
    # Your business logic goes here.

    return "You Rock!" if random_number.even?

    raise StandardError, "Busted :/"
  end
end
```

### Calling Services

**Safe call** - Returns a Result object:
```ruby
result = ItMightCrash.call(seed: 42)

if result.success?
  puts result.result
else
  puts result.error.message
end
```

**Dangerous call** - returns the value or raises an exception:
```ruby
begin
  result = ItMightCrash.call!(seed: 42)
  puts result
rescue StandardError => e
  puts e.message
end
```

## Running the Demo

```bash
bin/rails server
```

Visit `http://localhost:3000` to see the interactive demo.

<img width="916" height="462" alt="Screenshot 2025-10-25 at 1 28 46 PM" src="https://github.com/user-attachments/assets/076ba4bf-436c-4c87-8700-9eabca9c321e" />


