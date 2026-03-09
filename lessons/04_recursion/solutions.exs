# ============================================
# Lesson 4: SOLUTIONS
# Don't peek until you've tried!
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 4: SOLUTIONS")
IO.puts("=" |> String.duplicate(60))

# ============================================
# EXERCISE 1: Sum with Recursion
# ============================================
IO.puts("\n--- Exercise 1: Sum ---")

def sum_recursive([]) do
  0
end

def sum_recursive([head | tail]) do
  head + sum_recursive(tail)
end

IO.puts("sum([1,2,3,4,5]): #{sum_recursive([1, 2, 3, 4, 5])}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Base case: [] returns 0 (identity for addition)")
IO.puts("   Recursive case: head + sum of the rest")
IO.puts("   Each call gets 'smaller' (tail is shorter than list)")

# ============================================
# EXERCISE 2: Product with Recursion
# ============================================
IO.puts("\n--- Exercise 2: Product ---")

def product([]) do
  1
end

def product([head | tail]) do
  head * product(tail)
end

IO.puts("product([1,2,3,4]): #{product([1, 2, 3, 4])}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Base case: [] returns 1 (identity for multiplication)")
IO.puts("   Same pattern as sum, just with * instead of +")
IO.puts("   The pattern is universal: head OP recursive(tail)")

# ============================================
# EXERCISE 3: Count List with Recursion
# ============================================
IO.puts("\n--- Exercise 3: Count ---")

def count([]) do
  0
end

def count([_head | tail]) do
  1 + count(tail)
end

IO.puts("count([1,2,3,4,5]): #{count([1, 2, 3, 4, 5])}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   We don't care about head's value, only that it exists")
IO.puts("   Use _ to ignore values you don't need")
IO.puts("   This is exactly what length/1 does internally")

# ============================================
# EXERCISE 4: Reverse with Accumulator
# ============================================
IO.puts("\n--- Exercise 4: Reverse with Accumulator ---")

def reverse_acc(list) do
  reverse_acc(list, [])
end

defp reverse_acc([], acc) do
  acc
end

defp reverse_acc([head | tail], acc) do
  reverse_acc(tail, [head | acc])
end

IO.puts("reverse([1,2,3,4]): #{inspect(reverse_acc([1, 2, 3, 4]))}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Accumulator pattern: carry state forward")
IO.puts("   Instead of building [head | result_of_recursion]")
IO.puts("   We build [head | accumulator] and pass it down")
IO.puts("   Much more efficient! O(n) instead of O(n²)")

# ============================================
# EXERCISE 5: Maximum in List
# ============================================
IO.puts("\n--- Exercise 5: Maximum ---")

def max_val([x]) do
  x
end

def max_val([head | tail]) do
  max(head, max_val(tail))
end

IO.puts("max_val([3,1,4,1,5,9,2,6]): #{max_val([3, 1, 4, 1, 5, 9, 2, 6])}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Base case: single element is the max of that list")
IO.puts("   Recursive case: max of head vs max of tail")
IO.puts("   Uses Elixir's built-in max/2 function")
IO.puts("   Could also use accumulator pattern!")

# Alternative with accumulator:
def max_val_acc(list) do
  max_val_acc(tl(list), hd(list))
end

defp max_val_acc([], acc) do
  acc
end

defp max_val_acc([head | tail], acc) do
  max_val_acc(tail, max(head, acc))
end

# ============================================
# EXERCISE 6: Filter Even Numbers
# ============================================
IO.puts("\n--- Exercise 6: Filter Even ---")

def filter_even([]) do
  []
end

def filter_even([head | tail]) do
  if rem(head, 2) == 0 do
    [head | filter_even(tail)]
  else
    filter_even(tail)
  end
end

IO.puts("filter_even([1,2,3,4,5,6]): #{inspect(filter_even([1, 2, 3, 4, 5, 6]))}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Pattern: if condition, [head | recurse], else recurse")
IO.puts("   Either include head or skip it")
IO.puts("   This is exactly what Enum.filter does!")

# ============================================
# EXERCISE 7: Any? (Early Exit Recursion)
# ============================================
IO.puts("\n--- Exercise 7: Any? ---")

def any?([], _pred) do
  false
end

def any?([head | tail], pred) do
  if pred.(head) do
    true  # Found one! Short-circuit, don't check rest
  else
    any?(tail, pred)  # Keep looking
  end
end

any_odd = fn x -> rem(x, 2) == 1 end
IO.puts("any_odd([2,4,6]): #{any?([2, 4, 6], any_odd)}")
IO.puts("any_odd([2,4,5,6]): #{any?([2, 4, 5, 6], any_odd)}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Short-circuit: don't recurse when you have the answer")
IO.puts("   'true' exits immediately, doesn't check remaining elements")
IO.puts("   This is a form of lazy evaluation")

# ============================================
# EXERCISE 8: Take N Elements
# ============================================
IO.puts("\n--- Exercise 8: Take N ---")

def take([], _n) do
  []
end

def take(_list, 0) do
  []
end

def take([head | tail], n) do
  [head | take(tail, n - 1)]
end

IO.puts("take([1,2,3,4,5], 3): #{inspect(take([1, 2, 3, 4, 5], 3))}")
IO.puts("take([1,2], 5): #{inspect(take([1, 2], 5))}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Two base cases: empty list OR count reaches 0")
IO.puts("   Recursive case: take head, decrement count, continue")
IO.puts("   Order of clauses matters: more specific first!")

# ============================================
# EXERCISE 9: Duplicate Each Element
# ============================================
IO.puts("\n--- Exercise 9: Duplicate Each ---")

def duplicate_each(list) do
  duplicate_each(list, [])
end

defp duplicate_each([], acc) do
  Enum.reverse(acc)
end

defp duplicate_each([head | tail], acc) do
  duplicate_each(tail, [head, head | acc])
end

IO.puts("duplicate_each([1,2,3]): #{inspect(duplicate_each([1, 2, 3]))}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   For each element, prepend TWO copies to accumulator")
IO.puts("   Then reverse at the end (because we prepended)")
IO.puts("   This is more efficient than [head, head | recurse(tail)]")

# ============================================
# EXERCISE 10: Nested List Sum
# ============================================
IO.puts("\n--- Exercise 10: Deep Sum ---")

def deep_sum([]) do
  0
end

def deep_sum([head | tail]) when is_number(head) do
  head + deep_sum(tail)
end

def deep_sum([head | tail]) when is_list(head) do
  deep_sum(head) + deep_sum(tail)
end

IO.puts("deep_sum([1,[2,3],[4,[5,6]]]): #{deep_sum([1, [2, 3], [4, [5, 6]]])}")
IO.puts("deep_sum([1,2,3]): #{deep_sum([1, 2, 3])}")

IO.puts("\n📌 KEY INSIGHT:")
IO.puts("   Use guards to distinguish different cases")
IO.puts("   is_number(head) => it's a number, add it")
IO.puts("   is_list(head) => it's a nested list, recurse into it")
IO.puts("   This is the foundation of tree traversal!")

IO.puts("\n" <> "=" |> String.duplicate(60))
IO.puts("🎯 YOU'VE MASTERED RECURSION!")
IO.puts("=" |> String.duplicate(60))
IO.puts("\nNext: Lesson 5 — ADVANCED PATTERN MATCHING")
IO.puts("Then: Bonus exercises combining all four pillars!")
