# ============================================
# Lesson 2: SOLUTIONS
# Don't peek until you've tried!
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 2: SOLUTIONS")
IO.puts("=" |> String.duplicate(60))

# ============================================
# EXERCISE 1: Implement Status Handler
# ============================================
IO.puts("\n--- Exercise 1: Status Handler ---")

defmodule StatusHandler do
  def status({:ok, value}) do
    "Success: #{value}"
  end

  def status({:error, reason}) do
    "Error: #{reason}"
  end

  def status(_other) do
    "Unknown status"
  end
end

IO.puts(StatusHandler.status({:ok, 42}))
IO.puts(StatusHandler.status({:error, "timeout"}))
IO.puts(StatusHandler.status(:something))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Multiple function clauses are tried top-to-bottom.")
IO.puts("   The FIRST one that matches is used.")
IO.puts("   The underscore _ means 'anything'.")

# ============================================
# EXERCISE 2: Guards and Type Checking
# ============================================
IO.puts("\n--- Exercise 2: Type Checker ---")

defmodule TypeChecker do
  def describe(n) when is_integer(n) and n >= 0 do
    "non-negative: #{n}"
  end

  def describe(n) when is_integer(n) and n < 0 do
    "negative: #{n}"
  end

  def describe(n) when is_float(n) do
    "float: #{n}"
  end

  def describe(s) when is_binary(s) do
    "string: #{s}"
  end

  def describe(_other) do
    "other"
  end
end

IO.puts(TypeChecker.describe(42))
IO.puts(TypeChecker.describe(-5))
IO.puts(TypeChecker.describe(3.14))
IO.puts(TypeChecker.describe("hello"))
IO.puts(TypeChecker.describe(:atom))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Guards use 'when' to add conditions beyond pattern matching.")
IO.puts("   Common guards: is_integer, is_float, is_binary, is_list, >/<,>=,<=")
IO.puts("   Combine guards with 'and' and 'or'.")

# ============================================
# EXERCISE 3: List Pattern Matching
# ============================================
IO.puts("\n--- Exercise 3: List Operations ---")

defmodule ListOps do
  def first([head | _tail]) do
    head
  end

  def first([]) do
    nil
  end

  def second([_first, second | _tail]) do
    second
  end

  def second(_) do
    nil
  end

  def head_and_tail([head | tail]) do
    {head, tail}
  end

  def head_and_tail([]) do
    :empty
  end
end

IO.puts("First: #{ListOps.first([1, 2, 3])}")
IO.puts("Second: #{ListOps.second([1, 2, 3])}")
IO.puts("Head and tail: #{inspect(ListOps.head_and_tail([1, 2, 3]))}")
IO.puts("First of empty: #{ListOps.first([])}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   [head | tail] is THE fundamental pattern for lists.")
IO.puts("   [a, b | rest] matches lists with at least 2 elements.")
IO.puts("   Always handle the empty list case []!")

# ============================================
# EXERCISE 4: Multiple Function Clauses
# ============================================
IO.puts("\n--- Exercise 4: Repeat ---")

defmodule Repeat do
  def repeat(element) do
    repeat(element, 1)
  end

  def repeat(element, times) do
    List.duplicate(element, times)
  end
end

IO.puts("Repeat once: #{inspect(Repeat.repeat(5))}")
IO.puts("Repeat 3x: #{inspect(Repeat.repeat(5, 3))}")
IO.puts("Repeat 'a' 4x: #{inspect(Repeat.repeat("a", 4))}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   One clause with default behavior can delegate to another clause.")
IO.puts("   Repeat.repeat/1 calls Repeat.repeat/2 with default times=1.")
IO.puts("   This is called 'creating an interface' — multiple arities.")

# ============================================
# EXERCISE 5: Nested Pattern Matching
# ============================================
IO.puts("\n--- Exercise 5: Extract User Info ---")

def extract_user_info({:ok, %{user: %{name: name, email: email}}}) do
  "#{name} (#{email})"
end

def extract_user_info({:error, reason}) do
  "Error: #{reason}"
end

response = {:ok, %{user: %{name: "Alice", email: "alice@example.com"}}}
IO.puts(extract_user_info(response))
IO.puts(extract_user_info({:error, "not found"}))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Nested destructuring lets you reach deep into data structures.")
IO.puts("   {:ok, %{user: %{name: name}}} matches AND extracts 'name'.")
IO.puts("   This is SO much cleaner than: result[:data][:user][:name]")

# ============================================
# EXERCISE 6: Higher-Order Functions
# ============================================
IO.puts("\n--- Exercise 6: Apply Twice ---")

def apply_twice(f, x) do
  f.(f.(x))
end

f = fn x -> x * 2 end
IO.puts("apply_twice(2x, 5): #{apply_twice(f, 5)}")
IO.puts("apply_twice(+10, 3): #{apply_twice(fn x -> x + 10 end, 3)}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Functions are values! Pass them around, compose them, return them.")
IO.puts("   f.(x) calls the function f with argument x.")
IO.puts("   This is the foundation of functional programming.")

# ============================================
# EXERCISE 7: Guards Challenge
# ============================================
IO.puts("\n--- Exercise 7: Is Valid ---")

defmodule IsValid do
  def is_adult(age) when is_integer(age) and age >= 18 do
    true
  end

  def is_adult(_age) do
    false
  end

  def is_valid_email(email) when is_binary(email) do
    String.contains?(email, "@")
  end

  def is_valid_email(_) do
    false
  end

  def is_in_range(value, min, max)
      when is_number(value) and is_number(min) and is_number(max) do
    value >= min and value <= max
  end

  def is_in_range(_value, _min, _max) do
    false
  end
end

IO.puts("Is adult(25): #{IsValid.is_adult(25)}")
IO.puts("Is adult(15): #{IsValid.is_adult(15)}")
IO.puts("Valid email: #{IsValid.is_valid_email("alice@example.com")}")
IO.puts("Invalid email: #{IsValid.is_valid_email("no-at-sign")}")
IO.puts("In range(5, 1-10): #{IsValid.is_in_range(5, 1, 10)}")
IO.puts("In range(15, 1-10): #{IsValid.is_in_range(15, 1, 10)}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Guards protect your functions from invalid input.")
IO.puts("   Always have a catch-all clause that returns false.")
IO.puts("   This prevents unexpected errors and crashes.")

# ============================================
# EXERCISE 8: Pattern Matching Anonymous Fn
# ============================================
IO.puts("\n--- Exercise 8: Calculator Fn ---")

calculator = fn
  {:add, a, b} -> a + b
  {:multiply, a, b} -> a * b
  {:power, n} -> n * n
end

IO.puts("Add: #{calculator.({:add, 2, 3})}")
IO.puts("Multiply: #{calculator.({:multiply, 4, 5})}")
IO.puts("Power: #{calculator.({:power, 7})}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Anonymous functions can have multiple clauses too!")
IO.puts("   Use 'fn' with multiple patterns, separated by newlines.")
IO.puts("   This is perfect for small, focused logic blocks.")

# ============================================
# EXERCISE 9: Default Arguments
# ============================================
IO.puts("\n--- Exercise 9: Greet ---")

defmodule Greet do
  def welcome(name, greeting \\ "Hello") do
    "#{greeting}, #{name}!"
  end
end

IO.puts(Greet.welcome("Alice"))
IO.puts(Greet.welcome("Bob", "Hey"))
IO.puts(Greet.welcome("Charlie", "Greetings"))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Use \\ to provide default arguments.")
IO.puts("   Default args MUST come at the END of the parameter list.")
IO.puts("   This is cleaner than writing multiple function clauses.")

# ============================================
# EXERCISE 10: Complex Pattern + Guard
# ============================================
IO.puts("\n--- Exercise 10: Process Transaction ---")

def process_transaction({:transaction, amount, :debit}) when amount > 0 do
  "Withdrew: #{amount}"
end

def process_transaction({:transaction, amount, :credit}) when amount > 0 do
  "Deposited: #{amount}"
end

def process_transaction({:transaction, amount, _type}) when amount <= 0 do
  "Invalid amount: #{amount}"
end

IO.puts(process_transaction({:transaction, 100, :debit}))
IO.puts(process_transaction({:transaction, 50, :credit}))
IO.puts(process_transaction({:transaction, -10, :debit}))

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Combine pattern matching WITH guards for powerful control.")
IO.puts("   Pattern matching checks STRUCTURE; guards check VALUES.")
IO.puts("   Order matters! More specific clauses first, general last.")

IO.puts("\n" <> "=" |> String.duplicate(60))
IO.puts("🎯 YOU'VE MASTERED FUNCTIONS & PATTERN MATCHING!")
IO.puts("=" |> String.duplicate(60))
IO.puts("\nNext: Lesson 3 — LISTS & TUPLES")
IO.puts("Then: Lesson 4 — RECURSION")
IO.puts("Finally: Lesson 5 — ADVANCED PATTERN MATCHING")
