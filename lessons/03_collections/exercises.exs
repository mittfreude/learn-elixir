# ============================================
# Lesson 3: EXERCISES
# Try these before peeking at solutions!
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 3: EXERCISES")
IO.puts("=" |> String.duplicate(60))

# ============================================
# EXERCISE 1: Destructure a List
# ============================================
# Given: list = [10, 20, 30, 40, 50]
# Extract:
#   - The first element into `first`
#   - The second element into `second`
#   - The rest into `rest`
# Print: "First: 10, Second: 20, Rest count: 3"

# YOUR CODE HERE:
# list = [10, 20, 30, 40, 50]
# [first, second | rest] = ...
# IO.puts("First: #{first}, Second: #{second}, Rest count: #{length(rest)}")


# ============================================
# EXERCISE 2: Build a List by Prepending
# ============================================
# Start with an empty list: []
# Use prepending to add: 3, 2, 1 (in that order)
# Result should be [1, 2, 3]
# Print the result

# YOUR CODE HERE:
# result = []
# result = ...
# result = ...
# result = ...
# IO.puts(inspect(result))


# ============================================
# EXERCISE 3: Map and Filter Combined
# ============================================
# Given: scores = [45, 78, 92, 55, 88, 72, 60]
# - Filter scores >= 70 (passing grades)
# - Map each to letter grade: 90+=A, 80+=B, 70+=C
# - Print the result

# Hints:
#   1. Use Enum.filter to keep only >= 70
#   2. Use Enum.map with a function that assigns grades
#   3. Pattern match in the map function to check ranges

# YOUR CODE HERE:
# scores = [45, 78, 92, 55, 88, 72, 60]
# passing = ...
# grades = ...
# IO.puts(inspect(grades))


# ============================================
# EXERCISE 4: Use Reduce to Count
# ============================================
# Given: items = [:apple, :banana, :apple, :cherry, :apple, :banana]
# Use Enum.reduce to count occurrences of each item
# Result should be a map: %{apple: 3, banana: 2, cherry: 1}

# Hint: reduce needs an accumulator (start with %{})
#   Enum.reduce(items, %{}, fn item, acc -> ... end)

# YOUR CODE HERE:
# items = [:apple, :banana, :apple, :cherry, :apple, :banana]
# counts = Enum.reduce(items, %{}, fn item, acc ->
#   # For each item, update the count in acc
#   # Map.update(acc, item, 1, &(&1 + 1))
# end)
# IO.puts(inspect(counts))


# ============================================
# EXERCISE 5: List Comprehension
# ============================================
# Create a list of tuples {x, x*x} for x from 1 to 10
# But only include pairs where x*x > 30
# Print the result

# YOUR CODE HERE:
# result = [...]
# IO.puts(inspect(result))


# ============================================
# EXERCISE 6: Tuple Pattern Matching
# ============================================
# Given: responses = [
#   {:ok, "Alice", 200},
#   {:error, "Bob", "timeout"},
#   {:ok, "Charlie", 404},
#   {:error, "Dave", "server error"}
# ]
#
# Extract only the successful responses and get the names
# Result should be: ["Alice", "Charlie"]

# Hint: Use Enum.filter with pattern matching

# YOUR CODE HERE:
# responses = [
#   {:ok, "Alice", 200},
#   {:error, "Bob", "timeout"},
#   {:ok, "Charlie", 404},
#   {:error, "Dave", "server error"}
# ]
# names = ...
# IO.puts(inspect(names))


# ============================================
# EXERCISE 7: Transform Tuple to List
# ============================================
# Given: person_tuple = {:person, "Eve", 25, "engineer"}
# Convert to a map: %{name: "Eve", age: 25, role: "engineer"}
#
# Hint: Pattern match the tuple, then create the map

# YOUR CODE HERE:
# person_tuple = {:person, "Eve", 25, "engineer"}
# person_map = ...
# IO.puts(inspect(person_map))


# ============================================
# EXERCISE 8: Flatten and Remove Duplicates
# ============================================
# Given: nested = [[1, 2], [2, 3], [3, 4]]
# Flatten to: [1, 2, 2, 3, 3, 4]
# Then remove duplicates: [1, 2, 3, 4]

# Hints:
#   List.flatten(nested)
#   Enum.uniq(list)

# YOUR CODE HERE:
# nested = [[1, 2], [2, 3], [3, 4]]
# flattened = ...
# unique = ...
# IO.puts(inspect(unique))


# ============================================
# EXERCISE 9: Group By Operation
# ============================================
# Given: words = ["apple", "apricot", "banana", "berry", "cherry"]
# Group by first letter using a map:
#   %{
#     "a" => ["apple", "apricot"],
#     "b" => ["banana", "berry"],
#     "c" => ["cherry"]
#   }
#
# Hint: Use Enum.reduce and String.first/1

# YOUR CODE HERE:
# words = ["apple", "apricot", "banana", "berry", "cherry"]
# grouped = Enum.reduce(words, %{}, fn word, acc ->
#   first = String.first(word)
#   # Update acc with this word
# end)
# IO.puts(inspect(grouped))


# ============================================
# EXERCISE 10: Check List Membership
# ============================================
# Given: allowed_roles = [:admin, :user, :viewer]
# Given: roles_to_check = [:user, :guest, :admin, :super_admin]
#
# For each role to check, verify if it's in allowed_roles
# Print: "user: allowed" or "guest: not allowed"

# Hint: Use Enum.each and pattern matching

# YOUR CODE HERE:
# allowed_roles = [:admin, :user, :viewer]
# roles_to_check = [:user, :guest, :admin, :super_admin]
# Enum.each(roles_to_check, fn role ->
#   if Enum.member?(allowed_roles, role) do
#     IO.puts("#{role}: allowed")
#   else
#     IO.puts("#{role}: not allowed")
#   end
# end)


IO.puts("\n📝 Uncomment your solutions and test them!")
IO.puts("   Check solutions.exs when you're ready.\n")
