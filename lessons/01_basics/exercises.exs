# ============================================
# Lesson 1: EXERCISES
# Try to solve each one before looking at solutions.exs!
#
# Run with: elixir exercises.exs
# ============================================

IO.puts("=" |> String.duplicate(50))
IO.puts("  LESSON 1: EXERCISES")
IO.puts("=" |> String.duplicate(50))

# ============================================
# EXERCISE 1: Pattern Match the Tuple
# ============================================
# Given this tuple, use pattern matching to extract
# the status and the temperature value.
# Print: "Status: ok, Temperature: 72.5"

weather_data = {:ok, %{city: "Austin", temperature: 72.5, unit: :fahrenheit}}

# YOUR CODE HERE:
# {status, %{temperature: temp}} = ...
# IO.puts("Status: #{status}, Temperature: #{temp}")


# ============================================
# EXERCISE 2: Head and Tail
# ============================================
# Given this list, use pattern matching with [head | tail]
# to extract the first element and the rest.
# Print the head and the length of the tail.

scores = [98, 87, 92, 76, 88, 95]

# YOUR CODE HERE:
# [first | remaining] = ...
# IO.puts("First score: #{first}, Remaining count: #{length(remaining)}")


# ============================================
# EXERCISE 3: Nested Destructuring
# ============================================
# Extract the user's name from this nested structure.
# Print: "User: Charlie"

response = {:ok, %{data: %{user: %{name: "Charlie", id: 42}}, status: 200}}

# YOUR CODE HERE:
# {:ok, %{data: %{user: %{name: name}}}} = ...
# IO.puts("User: #{name}")


# ============================================
# EXERCISE 4: Pin Operator
# ============================================
# You expect the command to be :start.
# Use the pin operator to verify the command matches,
# then extract the payload.
# Print: "Payload: [1, 2, 3]"

expected_command = :start
message = {:start, [1, 2, 3]}

# YOUR CODE HERE:
# {^expected_command, payload} = ...
# IO.puts("Payload: #{inspect(payload)}")


# ============================================
# EXERCISE 5: Multiple Matches
# ============================================
# Given a list of tagged tuples, use pattern matching
# in Enum.each to print only the values of :ok tuples.
# Expected output:
#   Got value: 1
#   Got value: 3

results = [{:ok, 1}, {:error, "bad"}, {:ok, 3}, {:error, "nope"}]

# YOUR CODE HERE:
# Hint: Use Enum.each with a case statement
# Enum.each(results, fn result ->
#   case result do
#     {:ok, value} -> IO.puts("Got value: #{value}")
#     {:error, _} -> :skip
#   end
# end)


# ============================================
# EXERCISE 6: Map Update Syntax
# ============================================
# Given this map, create a NEW map where the age is 37.
# Remember: data is immutable! You create new data.
# Print the original and the new map.

person = %{name: "Ada", age: 36, lang: "Elixir"}

# YOUR CODE HERE:
# updated = %{person | age: 37}
# IO.puts("Original: #{inspect(person)}")
# IO.puts("Updated:  #{inspect(updated)}")


# ============================================
# EXERCISE 7: Think About It 🤔
# ============================================
# Without running this code, predict what happens:
#
#   a = 1
#   [^a, b, c] = [1, 2, 3]
#
# Questions:
#   1. Does it match or crash?
#   2. What are the values of b and c?
#   3. What if the list was [2, 2, 3] instead?
#
# Write your predictions as comments, then verify in IEx!

# YOUR PREDICTIONS:
# 1.
# 2.
# 3.


IO.puts("\n📝 Uncomment your solutions and run this file!")
IO.puts("   Check solutions.exs when you're ready.")
