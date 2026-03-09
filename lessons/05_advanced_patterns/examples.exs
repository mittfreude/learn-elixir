# ============================================
# Lesson 5: EXAMPLES — Advanced Pattern Matching
# Run with: elixir examples.exs
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 5: ADVANCED PATTERN MATCHING")
IO.puts("=" |> String.duplicate(60))

# ============================================
# 1. NESTED PATTERN MATCHING
# ============================================
IO.puts("\n--- 1. Nested Pattern Matching ---")

api_response = {:ok, %{user: %{name: "Alice", email: "alice@example.com"}}}

{:ok, %{user: %{name: name, email: email}}} = api_response
IO.puts("Extracted from nested: #{name} <#{email}>")

# ============================================
# 2. PARTIAL MATCHING (IGNORING EXTRA KEYS)
# ============================================
IO.puts("\n--- 2. Partial Matching ---")

person = %{name: "Bob", age: 30, role: "admin"}
%{name: name} = person
IO.puts("Name only: #{name} (age and role ignored)")

# ============================================
# 3. MULTIPLE CLAUSES FOR DIFFERENT STRUCTURES
# ============================================
IO.puts("\n--- 3. Multiple Clauses ---")

defmodule Processor do
  def process({:user, name}) do
    "User: #{name}"
  end

  def process({:admin, name, level}) do
    "Admin: #{name} (level #{level})"
  end

  def process({:guest}) do
    "Guest"
  end

  def process(other) do
    "Unknown: #{inspect(other)}"
  end

  # ============================================
  # 4. PATTERN MATCHING WITH RECURSION
  # ============================================
  def extract_valid([]), do: []

  def extract_valid([{:valid, item} | rest]) do
    [item | extract_valid(rest)]
  end

  def extract_valid([{:invalid, _} | rest]) do
    extract_valid(rest)
  end

  # ============================================
  # 5. PATTERN MATCHING WITH GUARDS
  # ============================================
  def validate_user(%{age: age, email: email}) when age >= 18 and is_binary(email) do
    {:ok, "Valid adult"}
  end

  def validate_user(%{age: age}) when age < 18 do
    {:error, "Too young"}
  end

  def validate_user(_) do
    {:error, "Invalid data"}
  end

  # ============================================
  # 6. DIFFERENT ARITIES WITH PATTERN MATCHING
  # ============================================
  def describe([]), do: "(empty)"
  def describe([single]), do: "One: #{single}"
  def describe([a, b]), do: "Two: #{a}, #{b}"
  def describe([first | rest]), do: "First: #{first}, plus #{length(rest)} more"

  # ============================================
  # 7. MAP PATTERN MATCHING
  # ============================================
  def extract_role(%{role: role}), do: role
  def extract_role(_), do: "unknown"

  # ============================================
  # 8. TUPLE WITH PATTERNS
  # ============================================
  def sum_pair({a, b}), do: a + b

  def head_tail([h | t]), do: {h, length(t)}
end

IO.puts(Processor.process({:user, "Alice"}))
IO.puts(Processor.process({:admin, "Bob", 5}))
IO.puts(Processor.process({:guest}))
IO.puts(Processor.process({:unknown, "test"}))

# ============================================
# 4. PATTERN MATCHING WITH LISTS
# ============================================
IO.puts("\n--- 4. Pattern Matching with Lists ---")

data = [
  {:valid, 1},
  {:invalid, "bad"},
  {:valid, 2},
  {:invalid, "worse"},
  {:valid, 3}
]

valid_items = Processor.extract_valid(data)
IO.puts("Valid items: #{inspect(valid_items)}")

# ============================================
# 5. VALIDATION WITH GUARDS
# ============================================
IO.puts("\n--- 5. Validation with Guards ---")

user1 = %{age: 25, email: "alice@example.com"}
user2 = %{age: 16}
user3 = %{age: 30, email: 123}  # Invalid email type

IO.puts(inspect(Processor.validate_user(user1)))
IO.puts(inspect(Processor.validate_user(user2)))
IO.puts(inspect(Processor.validate_user(user3)))

# ============================================
# 6. DIFFERENT ARITIES
# ============================================
IO.puts("\n--- 6. Different Arities (Pattern Dispatch) ---")

IO.puts(Processor.describe([]))
IO.puts(Processor.describe([1]))
IO.puts(Processor.describe([1, 2]))
IO.puts(Processor.describe([1, 2, 3]))
IO.puts(Processor.describe([1, 2, 3, 4, 5]))

# ============================================
# 7. PATTERN MATCHING IN COMPREHENSIONS
# ============================================
IO.puts("\n--- 7. Comprehensions with Pattern Matching ---")

responses = [
  {:ok, 1},
  {:error, "bad"},
  {:ok, 2},
  {:ok, 3},
  {:error, "worse"}
]

values = [v for {:ok, v} <- responses]
errors = [e for {:error, e} <- responses]

IO.puts("Success values: #{inspect(values)}")
IO.puts("Error messages: #{inspect(errors)}")

# ============================================
# 8. DESTRUCTURING IN PARAMETERS
# ============================================
IO.puts("\n--- 8. Destructuring Parameters ---")

IO.puts("Sum pair {3, 4}: #{Processor.sum_pair({3, 4})}")
IO.puts("Head/tail [1,2,3,4]: #{inspect(Processor.head_tail([1, 2, 3, 4]))}")
IO.puts("Extract role: #{Processor.extract_role(%{role: :admin})}")

# ============================================
# 9. REAL-WORLD: API RESPONSE HANDLER
# ============================================
IO.puts("\n--- 9. Real-World: API Response Handler ---")

defmodule APIHandler do
  def handle({:ok, %{"status" => status, "data" => data}}) when status in ["200", "201"] do
    {:ok, "Received #{length(data)} items"}
  end

  def handle({:ok, %{"status" => status, "error" => error}}) when status in ["400", "401"] do
    {:error, "Client error: #{error}"}
  end

  def handle({:ok, %{"status" => status}}) when status in ["500", "502"] do
    {:error, "Server error"}
  end

  def handle({:error, reason}) do
    {:error, "Connection failed: #{reason}"}
  end

  def handle(unknown) do
    {:error, "Unexpected: #{inspect(unknown)}"}
  end
end

ok_response = {:ok, %{"status" => "200", "data" => [1, 2, 3]}}
error_response = {:ok, %{"status" => "400", "error" => "Invalid input"}}
network_error = {:error, "timeout"}

IO.puts(inspect(APIHandler.handle(ok_response)))
IO.puts(inspect(APIHandler.handle(error_response)))
IO.puts(inspect(APIHandler.handle(network_error)))

# ============================================
# 10. PIN OPERATOR
# ============================================
IO.puts("\n--- 10. Pin Operator ---")

expected_type = :admin

def check_type({^expected_type, name}) do
  "This is an admin: #{name}"
end

def check_type({other_type, _name}) do
  "Not an admin, it's a #{other_type}"
end

IO.puts(check_type({:admin, "Alice"}))
IO.puts(check_type({:user, "Bob"}))

IO.puts("\n✅ Lesson 5 examples complete!")
