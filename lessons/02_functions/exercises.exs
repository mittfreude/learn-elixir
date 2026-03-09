# ============================================
# Lesson 2: EXERCISES
# Try these before peeking at solutions!
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 2: EXERCISES")
IO.puts("=" |> String.duplicate(60))

# ============================================
# EXERCISE 1: Implement Status Handler
# ============================================
# Implement a module `StatusHandler` with a function `status/1` that:
#   - Matches {:ok, value} and returns "Success: {value}"
#   - Matches {:error, reason} and returns "Error: {reason}"
#   - Matches anything else and returns "Unknown status"
#
# Test with:
#   StatusHandler.status({:ok, 42})
#   StatusHandler.status({:error, "timeout"})
#   StatusHandler.status(:something)

# YOUR CODE HERE:
defmodule StatusHandler do
  # def status(...) do
  # end
end

IO.puts("\nExercise 1 - Status Handler:")
# IO.puts(StatusHandler.status({:ok, 42}))
# IO.puts(StatusHandler.status({:error, "timeout"}))
# IO.puts(StatusHandler.status(:something))


# ============================================
# EXERCISE 2: Guards and Type Checking
# ============================================
# Implement a module `TypeChecker` with a function `describe/1` that:
#   - For integers >= 0: "non-negative: {n}"
#   - For integers < 0: "negative: {n}"
#   - For floats: "float: {n}"
#   - For strings: "string: {s}"
#   - For anything else: "other"

# YOUR CODE HERE:
defmodule TypeChecker do
  # def describe(...) do
  # end
end

IO.puts("\nExercise 2 - Type Checker:")
# IO.puts(TypeChecker.describe(42))
# IO.puts(TypeChecker.describe(-5))
# IO.puts(TypeChecker.describe(3.14))
# IO.puts(TypeChecker.describe("hello"))
# IO.puts(TypeChecker.describe(:atom))


# ============================================
# EXERCISE 3: List Pattern Matching
# ============================================
# Implement a module `ListOps` with:
#   - `first/1` - returns the first element
#   - `second/1` - returns the second element
#   - `head_and_tail/1` - returns {first_elem, rest_of_list}
#
# All functions should handle empty lists gracefully (return nil or :empty)

# YOUR CODE HERE:
defmodule ListOps do
  # def first(...) do
  # end
  # def second(...) do
  # end
  # def head_and_tail(...) do
  # end
end

IO.puts("\nExercise 3 - List Operations:")
# IO.puts(ListOps.first([1, 2, 3]))
# IO.puts(ListOps.second([1, 2, 3]))
# IO.puts(inspect(ListOps.head_and_tail([1, 2, 3])))
# IO.puts(ListOps.first([]))


# ============================================
# EXERCISE 4: Multiple Function Clauses
# ============================================
# Implement a module `Repeat` with:
#   - `repeat/1` - repeats the element once (returns a list with 1 copy)
#   - `repeat/2` - repeats the element n times
#
# For example:
#   Repeat.repeat(5) => [5]
#   Repeat.repeat(5, 3) => [5, 5, 5]

# Hint: You can use List.duplicate/2 from the Elixir standard library

# YOUR CODE HERE:
defmodule Repeat do
  # def repeat(...) do
  # end
end

IO.puts("\nExercise 4 - Repeat:")
# IO.puts(inspect(Repeat.repeat(5)))
# IO.puts(inspect(Repeat.repeat(5, 3)))
# IO.puts(inspect(Repeat.repeat("a", 4)))


# ============================================
# EXERCISE 5: Nested Pattern Matching
# ============================================
# Implement `extract_user_info/1` that takes a response like:
#   {:ok, %{user: %{name: "Alice", email: "alice@example.com"}}}
# and returns "Alice (alice@example.com)"
#
# If it's an error response:
#   {:error, reason}
# return "Error: {reason}"

# YOUR CODE HERE:
# def extract_user_info(...) do
# end

IO.puts("\nExercise 5 - Extract User Info:")
# response = {:ok, %{user: %{name: "Alice", email: "alice@example.com"}}}
# IO.puts(extract_user_info(response))
# IO.puts(extract_user_info({:error, "not found"}))


# ============================================
# EXERCISE 6: Higher-Order Functions
# ============================================
# Implement `apply_twice/2` that takes:
#   - A function `f`
#   - A value `x`
# and returns the result of applying f twice: f(f(x))
#
# For example:
#   f = fn x -> x * 2 end
#   apply_twice(f, 5)  # => 20  (5 * 2 * 2)

# YOUR CODE HERE:
# def apply_twice(...) do
# end

IO.puts("\nExercise 6 - Apply Twice:")
# f = fn x -> x * 2 end
# IO.puts(apply_twice(f, 5))
# IO.puts(apply_twice(fn x -> x + 10 end, 3))


# ============================================
# EXERCISE 7: Guards Challenge
# ============================================
# Implement a module `IsValid` with functions:
#   - `is_adult/1` - true if age >= 18
#   - `is_valid_email/1` - true if string contains "@"
#   - `is_in_range/3` - true if value is between min and max (inclusive)
#
# Each should return true or false.

# YOUR CODE HERE:
defmodule IsValid do
  # def is_adult(...) do
  # end
  # def is_valid_email(...) do
  # end
  # def is_in_range(...) do
  # end
end

IO.puts("\nExercise 7 - Is Valid:")
# IO.puts(IsValid.is_adult(25))
# IO.puts(IsValid.is_adult(15))
# IO.puts(IsValid.is_valid_email("alice@example.com"))
# IO.puts(IsValid.is_valid_email("invalid-email"))
# IO.puts(IsValid.is_in_range(5, 1, 10))
# IO.puts(IsValid.is_in_range(15, 1, 10))


# ============================================
# EXERCISE 8: Pattern Matching Anonymous Fn
# ============================================
# Create an anonymous function that:
#   - Matches {:add, a, b} and returns a + b
#   - Matches {:multiply, a, b} and returns a * b
#   - Matches {:power, n} and returns n * n
#
# Store it in a variable `calculator` and test it:
#   calculator.({:add, 2, 3})
#   calculator.({:multiply, 4, 5})
#   calculator.({:power, 7})

# YOUR CODE HERE:
# calculator = fn
# end

IO.puts("\nExercise 8 - Calculator Fn:")
# IO.puts(calculator.({:add, 2, 3}))
# IO.puts(calculator.({:multiply, 4, 5}))
# IO.puts(calculator.({:power, 7}))


# ============================================
# EXERCISE 9: Default Arguments
# ============================================
# Implement a module `Greet` with a function `welcome/1` and `welcome/2`:
#   - welcome(name) => "Hello, {name}!"
#   - welcome(name, greeting) => "{greeting}, {name}!"
#
# Bonus: Use default arguments instead of multiple clauses!

# YOUR CODE HERE:
defmodule Greet do
  # def welcome(...) do
  # end
end

IO.puts("\nExercise 9 - Greet:")
# IO.puts(Greet.welcome("Alice"))
# IO.puts(Greet.welcome("Bob", "Hey"))


# ============================================
# EXERCISE 10: Complex Pattern + Guard
# ============================================
# Implement `process_transaction/1` that matches:
#   {:transaction, amount, :debit} when amount > 0
#     => "Withdrew: {amount}"
#   {:transaction, amount, :credit} when amount > 0
#     => "Deposited: {amount}"
#   {:transaction, amount, _type} when amount <= 0
#     => "Invalid amount: {amount}"

# YOUR CODE HERE:
# def process_transaction(...) do
# end

IO.puts("\nExercise 10 - Process Transaction:")
# IO.puts(process_transaction({:transaction, 100, :debit}))
# IO.puts(process_transaction({:transaction, 50, :credit}))
# IO.puts(process_transaction({:transaction, -10, :debit}))


IO.puts("\n📝 Uncomment your solutions and test them!")
IO.puts("   Check solutions.exs when you're ready.\n")
