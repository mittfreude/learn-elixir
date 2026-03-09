# ============================================
# Lesson 2: EXAMPLES — Functions & Pattern Matching
# Run with: elixir examples.exs
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 2: FUNCTIONS & PATTERN MATCHING")
IO.puts("=" |> String.duplicate(60))

# ============================================
# 1. NAMED FUNCTIONS WITH PATTERN MATCHING
# ============================================
IO.puts("\n--- 1. Function Heads as Pattern Matching ---")

defmodule Greeter do
  def greet(%{role: :admin, name: name}) do
    "🔑 Welcome, Admin #{name}!"
  end

  def greet(%{role: :user, name: name}) do
    "👤 Hello, #{name}!"
  end

  def greet(%{name: name}) do
    "👋 Hi, #{name}!"
  end
end

IO.puts(Greeter.greet(%{role: :admin, name: "Alice"}))
IO.puts(Greeter.greet(%{role: :user, name: "Bob"}))
IO.puts(Greeter.greet(%{name: "Charlie"}))

# ============================================
# 2. GUARDS
# ============================================
IO.puts("\n--- 2. Guards (when clauses) ---")

defmodule Classifier do
  def classify(n) when is_integer(n) and n > 0 do
    "positive integer"
  end

  def classify(n) when is_integer(n) and n < 0 do
    "negative integer"
  end

  def classify(0) do
    "zero"
  end

  def classify(n) when is_float(n) do
    "float"
  end

  def classify(_) do
    "something else"
  end
end

IO.puts("5 is #{Classifier.classify(5)}")
IO.puts("-3 is #{Classifier.classify(-3)}")
IO.puts("0 is #{Classifier.classify(0)}")
IO.puts("3.14 is #{Classifier.classify(3.14)}")
IO.puts(":atom is #{Classifier.classify(:atom)}")

# ============================================
# 3. MULTIPLE CLAUSES (DIFFERENT ARITIES)
# ============================================
IO.puts("\n--- 3. Multiple Clauses (Different Arities) ---")

defmodule Describe do
  def say(x) do
    "One argument: #{inspect(x)}"
  end

  def say(x, y) do
    "Two arguments: #{inspect(x)} and #{inspect(y)}"
  end

  def say(x, y, z) do
    "Three arguments: #{inspect(x)}, #{inspect(y)}, #{inspect(z)}"
  end
end

IO.puts(Describe.say(42))
IO.puts(Describe.say(1, 2))
IO.puts(Describe.say(:a, :b, :c))

# ============================================
# 4. DESTRUCTURING IN FUNCTION HEADS
# ============================================
IO.puts("\n--- 4. Destructuring in Function Heads ---")

defmodule ProcessResult do
  def handle({:ok, value}) do
    "Success! Got: #{value}"
  end

  def handle({:error, reason}) do
    "Failed: #{reason}"
  end

  def handle([head | tail]) do
    "List with head=#{head}, #{length(tail)} more items"
  end
end

IO.puts(ProcessResult.handle({:ok, "data"}))
IO.puts(ProcessResult.handle({:error, "network timeout"}))
IO.puts(ProcessResult.handle([10, 20, 30]))

# ============================================
# 5. NESTED DESTRUCTURING
# ============================================
IO.puts("\n--- 5. Nested Destructuring ---")

defmodule ExtractUser do
  def get_name({:ok, %{user: %{name: name}}}) do
    name
  end

  def get_name({:error, _reason}) do
    "Unknown"
  end
end

api_response = {:ok, %{user: %{name: "Diana", id: 123}}}
IO.puts("Username: #{ExtractUser.get_name(api_response)}")

error_response = {:error, "unauthorized"}
IO.puts("Error case: #{ExtractUser.get_name(error_response)}")

# ============================================
# 6. ANONYMOUS FUNCTIONS
# ============================================
IO.puts("\n--- 6. Anonymous Functions ---")

add = fn a, b -> a + b end
IO.puts("2 + 3 = #{add.(2, 3)}")

multiply = fn x, y -> x * y end
IO.puts("4 * 5 = #{multiply.(4, 5)}")

# Anonymous functions with pattern matching
process_result = fn
  {:ok, value} -> "Success: #{value}"
  {:error, reason} -> "Failure: #{reason}"
end

IO.puts(process_result.({:ok, 42}))
IO.puts(process_result.({:error, "oops"}))

# ============================================
# 7. CLOSURES — CAPTURING ENVIRONMENT
# ============================================
IO.puts("\n--- 7. Closures ---")

make_multiplier = fn n ->
  fn x -> x * n end
end

times_two = make_multiplier.(2)
times_ten = make_multiplier.(10)

IO.puts("5 * 2 = #{times_two.(5)}")
IO.puts("5 * 10 = #{times_ten.(5)}")

# More complex closure
counter = fn ->
  count = 0
  fn
    :get -> count
    :increment -> count + 1
  end
end

# Note: This doesn't work as intended because of immutability.
# We're introducing agents/state later. For now, understand the concept!

# ============================================
# 8. THE & SHORTHAND
# ============================================
IO.puts("\n--- 8. The & Shorthand ---")

numbers = [1, 2, 3, 4, 5]

# Long form
doubled_long = Enum.map(numbers, fn x -> x * 2 end)
IO.puts("Doubled (long): #{inspect(doubled_long)}")

# Short form with &1
doubled_short = Enum.map(numbers, &(&1 * 2))
IO.puts("Doubled (short): #{inspect(doubled_short)}")

# Multiple args
pairs = [{1, 2}, {3, 4}, {5, 6}]
sums = Enum.map(pairs, fn {a, b} -> a + b end)
IO.puts("Sums: #{inspect(sums)}")

# Using existing functions with &
words = ["hello", "elixir", "world"]
upcased = Enum.map(words, &String.upcase/1)
IO.puts("Upcased: #{inspect(upcased)}")

# ============================================
# 9. DEFAULT ARGUMENTS
# ============================================
IO.puts("\n--- 9. Default Arguments ---")

defmodule Greeter2 do
  def welcome(name, greeting \\ "Hello") do
    "#{greeting}, #{name}!"
  end
end

IO.puts(Greeter2.welcome("Alice"))
IO.puts(Greeter2.welcome("Bob", "Hey"))
IO.puts(Greeter2.welcome("Charlie", "Greetings"))

# ============================================
# 10. THE 'with' EXPRESSION
# ============================================
IO.puts("\n--- 10. The 'with' Expression ---")

defmodule FileProcessor do
  def process_safely(filename) do
    with {:ok, content} <- read_file(filename),
         {:ok, parsed} <- parse_json(content),
         {:ok, result} <- validate_data(parsed) do
      {:ok, result}
    else
      {:error, reason} -> {:error, reason}
    end
  end

  defp read_file(name) do
    # Simulate reading a file
    case name do
      "good.json" -> {:ok, ~s({"name": "Alice"})}
      _other -> {:error, "File not found"}
    end
  end

  defp parse_json(content) do
    # Simulate parsing JSON
    case content do
      ~s({"name": "Alice"}) -> {:ok, %{"name" => "Alice"}}
      _other -> {:error, "Invalid JSON"}
    end
  end

  defp validate_data(data) do
    # Simulate validation
    case data do
      %{"name" => name} when is_binary(name) -> {:ok, data}
      _other -> {:error, "Invalid data"}
    end
  end
end

IO.puts(inspect(FileProcessor.process_safely("good.json")))
IO.puts(inspect(FileProcessor.process_safely("missing.json")))

# ============================================
# 11. FUNCTION COMPOSITION (TEASER)
# ============================================
IO.puts("\n--- 11. Function Composition (Teaser) ---")

# The |> pipe operator passes the result to the next function
result =
  [1, 2, 3, 4, 5]
  |> Enum.map(&(&1 * 2))
  |> Enum.filter(&(&1 > 4))
  |> Enum.sum()

IO.puts("Pipeline result: #{result}")

IO.puts("\n✅ Lesson 2 examples complete!")
