# ============================================
# Lesson 4: EXERCISES — Recursion
# Try these before peeking at solutions!
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 4: EXERCISES")
IO.puts("=" |> String.duplicate(60))

# ============================================
# EXERCISE 1: Sum with Recursion
# ============================================
# Implement sum_recursive/1 that sums all elements in a list
# Base case: [] => 0
# Recursive case: [head | tail] => head + sum_recursive(tail)

# YOUR CODE HERE:
# def sum_recursive([]) do
# end
# def sum_recursive([head | tail]) do
# end

# Test:
# IO.puts(sum_recursive([1, 2, 3, 4, 5]))  # => 15


# ============================================
# EXERCISE 2: Product with Recursion
# ============================================
# Implement product/1 that multiplies all elements in a list
# Base case: [] => 1 (multiplicative identity)
# Recursive case: multiply head by product of tail

# YOUR CODE HERE:


# Test:
# IO.puts(product([1, 2, 3, 4]))  # => 24


# ============================================
# EXERCISE 3: Count List with Recursion
# ============================================
# Implement count/1 that returns the length of a list
# Do NOT use the built-in length/1
# Base case: [] => 0
# Recursive case: 1 + count(tail)

# YOUR CODE HERE:


# Test:
# IO.puts(count([1, 2, 3, 4, 5]))  # => 5


# ============================================
# EXERCISE 4: Reverse with Accumulator
# ============================================
# Implement reverse_acc/1 that reverses a list using an accumulator
# Pattern: reverse_acc(list, []) then reverse_acc([], acc, [])
# Use prepending ([head | acc]) to build the result

# YOUR CODE HERE:


# Test:
# IO.puts(inspect(reverse_acc([1, 2, 3, 4])))  # => [4, 3, 2, 1]


# ============================================
# EXERCISE 5: Maximum in List
# ============================================
# Implement max_val/1 that finds the maximum value in a non-empty list
# Hint: Use an accumulator that tracks the max found so far
# Recursion with two clauses: base case (1 element) and recursive

# YOUR CODE HERE:


# Test:
# IO.puts(max_val([3, 1, 4, 1, 5, 9, 2, 6]))  # => 9


# ============================================
# EXERCISE 6: Filter Even Numbers
# ============================================
# Implement filter_even/1 that returns only even numbers from a list
# Use recursion, not Enum.filter
# Base case: [] => []
# Recursive case: check if head is even, include or skip, then recurse

# YOUR CODE HERE:


# Test:
# IO.puts(inspect(filter_even([1, 2, 3, 4, 5, 6])))  # => [2, 4, 6]


# ============================================
# EXERCISE 7: Any? (Early Exit Recursion)
# ============================================
# Implement any?/2 that checks if ANY element matches a predicate
# Short-circuit: return true as soon as you find a match
# Base case: [] => false
# Recursive case: check head, if match return true, else check tail

# YOUR CODE HERE:


# Test:
# any_odd = fn x -> rem(x, 2) == 1 end
# IO.puts(any?([2, 4, 6], any_odd))     # => false
# IO.puts(any?([2, 4, 5, 6], any_odd))  # => true


# ============================================
# EXERCISE 8: Take N Elements
# ============================================
# Implement take/2 that returns the first n elements of a list
# Recursion with two parameters: list and count
# Base case: count == 0 => []
# Base case: empty list => []
# Recursive case: take 1 element, decrement count, continue

# YOUR CODE HERE:


# Test:
# IO.puts(inspect(take([1, 2, 3, 4, 5], 3)))  # => [1, 2, 3]
# IO.puts(inspect(take([1, 2], 5)))            # => [1, 2]


# ============================================
# EXERCISE 9: Duplicate Each Element
# ============================================
# Implement duplicate_each/1 that duplicates each element in a list
# Example: [1, 2, 3] => [1, 1, 2, 2, 3, 3]
# Use accumulator and prepend, then reverse

# YOUR CODE HERE:


# Test:
# IO.puts(inspect(duplicate_each([1, 2, 3])))  # => [1, 1, 2, 2, 3, 3]


# ============================================
# EXERCISE 10: Nested List Sum
# ============================================
# Implement deep_sum/1 that sums all numbers in a nested list
# Example: [1, [2, 3], [4, [5, 6]]] => 21
# Recursion with pattern matching for lists and numbers
# Hint: Use pattern matching to distinguish lists from numbers

# YOUR CODE HERE:


# Test:
# IO.puts(deep_sum([1, [2, 3], [4, [5, 6]]]))  # => 21
# IO.puts(deep_sum([1, 2, 3]))                   # => 6


IO.puts("\n📝 Uncomment your solutions and test them!")
IO.puts("   Check solutions.exs when you're ready.\n")
