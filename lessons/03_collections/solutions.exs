# ============================================
# Lesson 3: SOLUTIONS
# Don't peek until you've tried!
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 3: SOLUTIONS")
IO.puts("=" |> String.duplicate(60))

# ============================================
# EXERCISE 1: Destructure a List
# ============================================
IO.puts("\n--- Exercise 1: Destructure a List ---")

list = [10, 20, 30, 40, 50]
[first, second | rest] = list
IO.puts("First: #{first}, Second: #{second}, Rest count: #{length(rest)}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   [a, b | rest] means: match first two elements, rest goes in 'rest'")
IO.puts("   This is the fundamental Elixir pattern for list processing.")

# ============================================
# EXERCISE 2: Build a List by Prepending
# ============================================
IO.puts("\n--- Exercise 2: Build a List by Prepending ---")

result = []
result = [3 | result]  # => [3]
result = [2 | result]  # => [2, 3]
result = [1 | result]  # => [1, 2, 3]
IO.puts(inspect(result))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Prepending with [x | list] is O(1) — always use this!")
IO.puts("   Appending with ++ is O(n) — avoid it.")
IO.puts("   If you build a list by prepending, you might need to reverse().")

# ============================================
# EXERCISE 3: Map and Filter Combined
# ============================================
IO.puts("\n--- Exercise 3: Map and Filter Combined ---")

scores = [45, 78, 92, 55, 88, 72, 60]

passing =
  Enum.filter(scores, &(&1 >= 70))

grades =
  Enum.map(passing, fn score ->
    cond do
      score >= 90 -> {score, :A}
      score >= 80 -> {score, :B}
      score >= 70 -> {score, :C}
    end
  end)

IO.puts(inspect(grades))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Use |> to chain Enum operations: filter |> map |> etc")
IO.puts("   Each operation transforms the data one step at a time.")

# ============================================
# EXERCISE 4: Use Reduce to Count
# ============================================
IO.puts("\n--- Exercise 4: Reduce to Count ---")

items = [:apple, :banana, :apple, :cherry, :apple, :banana]

counts =
  Enum.reduce(items, %{}, fn item, acc ->
    Map.update(acc, item, 1, &(&1 + 1))
  end)

IO.puts(inspect(counts))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Reduce combines all elements into a single value.")
IO.puts("   Start with an accumulator (%{}) and update it for each item.")
IO.puts("   Map.update/4 sets key to 1 if not present, increments otherwise.")

# ============================================
# EXERCISE 5: List Comprehension
# ============================================
IO.puts("\n--- Exercise 5: List Comprehension ---")

result = [{x, x * x} for x <- 1..10, x * x > 30]
IO.puts(inspect(result))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   [expr for x <- iterable, condition] is elegant syntax.")
IO.puts("   But [x | x <- list, cond] and Enum.filter + Enum.map work too.")

# ============================================
# EXERCISE 6: Tuple Pattern Matching
# ============================================
IO.puts("\n--- Exercise 6: Tuple Pattern Matching ---")

responses = [
  {:ok, "Alice", 200},
  {:error, "Bob", "timeout"},
  {:ok, "Charlie", 404},
  {:error, "Dave", "server error"}
]

names =
  Enum.filter(responses, fn
    {:ok, _name, _code} -> true
    _other -> false
  end)
  |> Enum.map(fn {:ok, name, _code} -> name end)

IO.puts(inspect(names))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Pattern match inside Enum.filter to select items.")
IO.puts("   Then map over the filtered results to extract what you need.")
IO.puts("   This is SO much cleaner than loop + if checks in other languages!")

# ============================================
# EXERCISE 7: Transform Tuple to List
# ============================================
IO.puts("\n--- Exercise 7: Transform Tuple to Map ---")

person_tuple = {:person, "Eve", 25, "engineer"}
{:person, name, age, role} = person_tuple

person_map = %{name: name, age: age, role: role}
IO.puts(inspect(person_map))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Pattern match to extract values, then rebuild as a map.")
IO.puts("   Or use a more general approach with Tuple.to_list.")

# ============================================
# EXERCISE 8: Flatten and Remove Duplicates
# ============================================
IO.puts("\n--- Exercise 8: Flatten and Unique ---")

nested = [[1, 2], [2, 3], [3, 4]]
flattened = List.flatten(nested)
unique = Enum.uniq(flattened)

IO.puts(inspect(unique))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   List.flatten/1 recursively flattens all levels.")
IO.puts("   Enum.uniq/1 removes duplicates while preserving order.")

# ============================================
# EXERCISE 9: Group By Operation
# ============================================
IO.puts("\n--- Exercise 9: Group By ---")

words = ["apple", "apricot", "banana", "berry", "cherry"]

grouped =
  Enum.reduce(words, %{}, fn word, acc ->
    first = String.first(word)
    # Add to the list for this first letter
    Map.update(acc, first, [word], &(&1 ++ [word]))
  end)

IO.puts(inspect(grouped))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Reduce can build complex data structures.")
IO.puts("   For each word, get its first letter and add to the group.")
IO.puts("   Map.update/4 creates a new list if the key doesn't exist.")

# ============================================
# EXERCISE 10: Check List Membership
# ============================================
IO.puts("\n--- Exercise 10: Check Membership ---")

allowed_roles = [:admin, :user, :viewer]
roles_to_check = [:user, :guest, :admin, :super_admin]

Enum.each(roles_to_check, fn role ->
  if Enum.member?(allowed_roles, role) do
    IO.puts("#{role}: allowed")
  else
    IO.puts("#{role}: not allowed")
  end
end)

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Enum.member?/2 checks if an element is in a list.")
IO.puts("   Enum.each/2 iterates for side effects (like printing).")
IO.puts("   Use map/filter when you need a new list; each when you don't.")

IO.puts("\n" <> "=" |> String.duplicate(60))
IO.puts("🎯 YOU'VE MASTERED LISTS & TUPLES!")
IO.puts("=" |> String.duplicate(60))
IO.puts("\nNext: Lesson 4 — RECURSION")
IO.puts("This is where Elixir truly shines.")
