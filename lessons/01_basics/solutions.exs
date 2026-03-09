# ============================================
# Lesson 1: SOLUTIONS
# Don't peek until you've tried the exercises!
# ============================================

IO.puts("=" |> String.duplicate(50))
IO.puts("  LESSON 1: SOLUTIONS")
IO.puts("=" |> String.duplicate(50))

# ============================================
# EXERCISE 1: Pattern Match the Tuple
# ============================================
IO.puts("\n--- Exercise 1 ---")

weather_data = {:ok, %{city: "Austin", temperature: 72.5, unit: :fahrenheit}}

# We match the outer tuple AND destructure the inner map in one expression.
# We don't need to match ALL keys — just the ones we care about.
{status, %{temperature: temp}} = weather_data
IO.puts("Status: #{status}, Temperature: #{temp}")

# KEY INSIGHT: Pattern matching lets you reach deep into nested structures
# in a single, readable expression. No need for data.get("key").get("nested")!


# ============================================
# EXERCISE 2: Head and Tail
# ============================================
IO.puts("\n--- Exercise 2 ---")

scores = [98, 87, 92, 76, 88, 95]

[first | remaining] = scores
IO.puts("First score: #{first}, Remaining count: #{length(remaining)}")
# => First score: 98, Remaining count: 5

# KEY INSIGHT: [head | tail] is THE fundamental list operation in Elixir.
# Lists are linked lists, so getting the head is O(1), but getting the
# last element is O(n). This shapes how you think about data processing.


# ============================================
# EXERCISE 3: Nested Destructuring
# ============================================
IO.puts("\n--- Exercise 3 ---")

response = {:ok, %{data: %{user: %{name: "Charlie", id: 42}}, status: 200}}

{:ok, %{data: %{user: %{name: name}}}} = response
IO.puts("User: #{name}")

# KEY INSIGHT: You can pattern match arbitrarily deep structures.
# This is incredibly powerful for working with API responses, JSON, etc.
# If the structure doesn't match, you get a clear MatchError.


# ============================================
# EXERCISE 4: Pin Operator
# ============================================
IO.puts("\n--- Exercise 4 ---")

expected_command = :start
message = {:start, [1, 2, 3]}

{^expected_command, payload} = message
IO.puts("Payload: #{inspect(payload)}")

# KEY INSIGHT: Without ^, `expected_command` would just rebind to whatever
# value is there. The pin operator says "I KNOW what this should be —
# verify it for me." This is huge for writing defensive code.


# ============================================
# EXERCISE 5: Multiple Matches
# ============================================
IO.puts("\n--- Exercise 5 ---")

results = [{:ok, 1}, {:error, "bad"}, {:ok, 3}, {:error, "nope"}]

Enum.each(results, fn result ->
  case result do
    {:ok, value} -> IO.puts("Got value: #{value}")
    {:error, _reason} -> :skip   # _ prefix means "I know it's there but don't need it"
  end
end)

# KEY INSIGHT: This is the "tagged tuple" pattern — Elixir's primary way
# of handling success/failure. You'll see {:ok, _} and {:error, _} everywhere.
# `case` + pattern matching = Elixir's version of if/else chains.


# ============================================
# EXERCISE 6: Map Update Syntax
# ============================================
IO.puts("\n--- Exercise 6 ---")

person = %{name: "Ada", age: 36, lang: "Elixir"}
updated = %{person | age: 37}
IO.puts("Original: #{inspect(person)}")
IO.puts("Updated:  #{inspect(updated)}")

# KEY INSIGHT: %{map | key: new_value} creates a NEW map.
# The original is unchanged. This is immutability in action.
# Note: This syntax only works for EXISTING keys. To add a new key,
# use Map.put(map, :new_key, value).


# ============================================
# EXERCISE 7: Think About It 🤔
# ============================================
IO.puts("\n--- Exercise 7 ---")

a = 1
[^a, b, c] = [1, 2, 3]
IO.puts("b = #{b}, c = #{c}")

# ANSWERS:
# 1. It MATCHES successfully because a is 1, and the first element is 1.
# 2. b = 2, c = 3
# 3. If the list was [2, 2, 3], it would CRASH with a MatchError
#    because ^a pins to 1, and 1 ≠ 2.

# Let's prove answer 3:
try do
  [^a, _b, _c] = [2, 2, 3]
rescue
  MatchError -> IO.puts("Confirmed: [2, 2, 3] doesn't match when a is pinned to 1!")
end

IO.puts("\n✅ All solutions complete!")
IO.puts("🎯 Next up: Lesson 2 — Functions!")
