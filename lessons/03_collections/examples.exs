# ============================================
# Lesson 3: EXAMPLES — Lists & Tuples
# Run with: elixir examples.exs
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 3: COLLECTIONS — LISTS & TUPLES")
IO.puts("=" |> String.duplicate(60))

# ============================================
# 1. LISTS: THE BASICS
# ============================================
IO.puts("\n--- 1. Lists: The Basics ---")

list = [1, 2, 3, 4, 5]
IO.puts("List: #{inspect(list)}")

# Head and tail
IO.puts("Head: #{hd(list)}")
IO.puts("Tail: #{inspect(tl(list))}")

# Length (O(n)!)
IO.puts("Length: #{length(list)}")

# ============================================
# 2. PATTERN MATCHING WITH LISTS
# ============================================
IO.puts("\n--- 2. Pattern Matching with Lists ---")

[first, second | rest] = [10, 20, 30, 40, 50]
IO.puts("First: #{first}, Second: #{second}, Rest: #{inspect(rest)}")

# Matching with only head and tail
[head | tail] = [:a, :b, :c]
IO.puts("Head: #{head}, Tail: #{inspect(tail)}")

# Single element list
[only] = [42]
IO.puts("Only element: #{only}")

# ============================================
# 3. BUILDING LISTS
# ============================================
IO.puts("\n--- 3. Building Lists ---")

# Prepending (O(1) — efficient!)
new_list = [0 | [1, 2, 3]]
IO.puts("Prepend [0 | [1,2,3]]: #{inspect(new_list)}")

# Appending with ++ (O(n) — less efficient)
combined = [1, 2] ++ [3, 4]
IO.puts("Append [1,2] ++ [3,4]: #{inspect(combined)}")

# Subtracting
result = [1, 2, 3, 4] -- [2, 4]
IO.puts("Subtract [1,2,3,4] -- [2,4]: #{inspect(result)}")

# ============================================
# 4. ENUM: MAP, FILTER, REDUCE
# ============================================
IO.puts("\n--- 4. Enum Operations ---")

numbers = [1, 2, 3, 4, 5]

# Map
doubled = Enum.map(numbers, &(&1 * 2))
IO.puts("Map (*2): #{inspect(doubled)}")

# Filter
evens = Enum.filter(numbers, &(rem(&1, 2) == 0))
IO.puts("Filter (evens): #{inspect(evens)}")

# Sum
sum = Enum.sum(numbers)
IO.puts("Sum: #{sum}")

# Reduce (fold)
product = Enum.reduce(numbers, 1, &(&1 * &2))
IO.puts("Product (reduce): #{product}")

# ============================================
# 5. COMPREHENSIONS
# ============================================
IO.puts("\n--- 5. List Comprehensions ---")

# Simple map
result1 = [x * 2 for x <- [1, 2, 3, 4]]
IO.puts("Simple: [x * 2 for x <- [1,2,3,4]]: #{inspect(result1)}")

# With filter
result2 = [x for x <- [1, 2, 3, 4, 5], x > 2]
IO.puts("With filter (x > 2): #{inspect(result2)}")

# Nested comprehension
result3 = for x <- [1, 2], y <- [:a, :b], do: {x, y}
IO.puts("Nested: for x <- [1,2], y <- [:a,:b]: #{inspect(result3)}")

# Range comprehension
result4 = [x for x <- 1..5, rem(x, 2) == 0]
IO.puts("Evens from range 1..5: #{inspect(result4)}")

# ============================================
# 6. TUPLES: FIXED SIZE
# ============================================
IO.puts("\n--- 6. Tuples: Fixed Size ---")

tuple = {:ok, "data", 200}
IO.puts("Tuple: #{inspect(tuple)}")

# Element access (O(1))
IO.puts("Element at index 1: #{elem(tuple, 1)}")

# Size (O(1))
IO.puts("Size: #{tuple_size(tuple)}")

# ============================================
# 7. TUPLE MODIFICATION
# ============================================
IO.puts("\n--- 7. Tuple Modification ---")

original = {:ok, "old", 200}
updated = put_elem(original, 1, "new")
IO.puts("Original: #{inspect(original)}")
IO.puts("Updated: #{inspect(updated)}")
IO.puts("(Original unchanged — immutability!)")

# ============================================
# 8. PATTERN MATCHING WITH TUPLES
# ============================================
IO.puts("\n--- 8. Pattern Matching with Tuples ---")

# Success/error pattern
process_result = fn
  {:ok, value} -> "Success: #{value}"
  {:error, reason} -> "Error: #{reason}"
end

IO.puts(process_result.({:ok, 42}))
IO.puts(process_result.({:error, "timeout"}))

# Tagged data
{:person, name, age} = {:person, "Alice", 30}
IO.puts("Name: #{name}, Age: #{age}")

# ============================================
# 9. CONVERSIONS
# ============================================
IO.puts("\n--- 9. Conversions Between Types ---")

list_to_tuple = List.to_tuple([1, 2, 3])
IO.puts("List to tuple: #{inspect(list_to_tuple)}")

tuple_to_list = Tuple.to_list({:a, :b, :c})
IO.puts("Tuple to list: #{inspect(tuple_to_list)}")

# ============================================
# 10. LISTS VS TUPLES: ACCESS PATTERNS
# ============================================
IO.puts("\n--- 10. Lists vs Tuples ---")

# Lists: sequential access
list = [10, 20, 30, 40, 50]
IO.puts("List sequential access:")
IO.puts("  hd(list): #{hd(list)}")
IO.puts("  tl(list): #{inspect(tl(list))}")

# Tuples: random access
tuple = {10, 20, 30, 40, 50}
IO.puts("Tuple random access:")
IO.puts("  elem(tuple, 0): #{elem(tuple, 0)}")
IO.puts("  elem(tuple, 2): #{elem(tuple, 2)}")
IO.puts("  elem(tuple, 4): #{elem(tuple, 4)}")

# ============================================
# 11. PRACTICAL: PROCESSING A LIST
# ============================================
IO.puts("\n--- 11. Practical: Processing a List ---")

data = [
  {:user, "Alice", :admin},
  {:user, "Bob", :viewer},
  {:user, "Charlie", :admin}
]

# Extract admins
admins =
  Enum.filter(data, fn {:user, _name, role} -> role == :admin end)
  |> Enum.map(fn {:user, name, _role} -> name end)

IO.puts("Admins: #{inspect(admins)}")

# ============================================
# 12. PRACTICAL: BUILDING A RESULT
# ============================================
IO.puts("\n--- 12. Practical: Building Results ---")

def process_scores(scores) do
  scores
  |> Enum.filter(&(&1 >= 60))    # Pass (60+)
  |> Enum.map(&(&1 - 10))         # Curve down by 10
  |> Enum.sort(:desc)             # Sort descending
end

final_scores = process_scores([45, 78, 92, 55, 88, 72])
IO.puts("Final scores: #{inspect(final_scores)}")

IO.puts("\n✅ Lesson 3 examples complete!")
