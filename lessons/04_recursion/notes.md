# Lesson 4: Recursion

## 🎯 Big Picture

In imperative languages, you use **loops** (for, while) to process sequences.

In Elixir, **loops don't exist**. Instead, you use **recursion**.

This isn't a limitation—it's a **feature**. Recursion + pattern matching + immutability = incredibly elegant code.

---

## 1️⃣ The Fundamental Pattern

Every recursive function has two parts:

```elixir
def process([]) do
  # BASE CASE: What to do when the input is empty?
  # Must terminate — otherwise infinite recursion!
  []
end

def process([head | tail]) do
  # RECURSIVE CASE: Process head, then recurse on tail
  # Each call must get "smaller" (move toward base case)
  [head * 2 | process(tail)]
end
```

**Pattern:**
1. **Base case** — handles the terminal condition (usually empty list `[]`)
2. **Recursive case** — handles the inductive step (one element + rest)

---

## 2️⃣ Classic Recursion Examples

### Example 1: Sum a List

```elixir
def sum([]) do
  0  # Base case: sum of empty list is 0
end

def sum([head | tail]) do
  head + sum(tail)  # Recursively sum the tail, add head
end

sum([1, 2, 3, 4, 5])  # => 15
```

**Execution trace:**
```
sum([1, 2, 3, 4, 5])
= 1 + sum([2, 3, 4, 5])
= 1 + (2 + sum([3, 4, 5]))
= 1 + (2 + (3 + sum([4, 5])))
= 1 + (2 + (3 + (4 + sum([5]))))
= 1 + (2 + (3 + (4 + (5 + sum([])))))
= 1 + (2 + (3 + (4 + (5 + 0))))
= 15
```

### Example 2: Length of a List

```elixir
def length_custom([]) do
  0
end

def length_custom([_head | tail]) do
  1 + length_custom(tail)
end
```

### Example 3: Reverse a List

```elixir
def reverse([]) do
  []
end

def reverse([head | tail]) do
  reverse(tail) ++ [head]
end

reverse([1, 2, 3])  # => [3, 2, 1]
```

**But watch out!** This is elegant but **inefficient** (O(n²)) because `++` is O(n).

---

## 3️⃣ The Accumulator Pattern

For better performance, use an **accumulator** to build results:

```elixir
def reverse(list) do
  reverse(list, [])
end

defp reverse([], acc) do
  acc  # Base case: return accumulated result
end

defp reverse([head | tail], acc) do
  reverse(tail, [head | acc])  # Prepend head to acc, continue
end

reverse([1, 2, 3])  # => [3, 2, 1]
```

**Why accumulator?**
- ✅ Efficient: no `++` operations
- ✅ Only one pass through the list
- ✅ Naturally leads to **tail recursion** (more on that below)

**Execution trace:**
```
reverse([1, 2, 3], [])
= reverse([2, 3], [1])       # Prepend 1 to acc
= reverse([3], [2, 1])       # Prepend 2 to acc
= reverse([], [3, 2, 1])     # Prepend 3 to acc
= [3, 2, 1]                  # Base case: return acc
```

### Accumulator Pattern: Map

```elixir
def map_custom(list, func) do
  map_custom(list, func, [])
end

defp map_custom([], _func, acc) do
  Enum.reverse(acc)  # Reverse because we prepended
end

defp map_custom([head | tail], func, acc) do
  map_custom(tail, func, [func.(head) | acc])
end

map_custom([1, 2, 3], &(&1 * 2))  # => [2, 4, 6]
```

### Accumulator Pattern: Filter

```elixir
def filter_custom(list, pred) do
  filter_custom(list, pred, [])
end

defp filter_custom([], _pred, acc) do
  Enum.reverse(acc)
end

defp filter_custom([head | tail], pred, acc) do
  if pred.(head) do
    filter_custom(tail, pred, [head | acc])
  else
    filter_custom(tail, pred, acc)  # Skip this element
  end
end

filter_custom([1, 2, 3, 4, 5], &(&1 > 2))  # => [3, 4, 5]
```

---

## 4️⃣ Tail Recursion (Optional Optimization)

**Important:** In Elixir, tail recursion is **an optimization**, not a requirement.

If a function's **last operation** is a recursive call (not an addition, concatenation, etc.), the compiler can optimize it to reuse the stack frame. This prevents stack overflow on very large lists.

### Not Tail Recursive (Last operation is `+`)

```elixir
def sum([]) do
  0
end

def sum([head | tail]) do
  head + sum(tail)  # Last operation is +, not recursion
end
```

### Tail Recursive (Last operation is recursive call)

```elixir
def sum(list) do
  sum(list, 0)
end

defp sum([], acc) do
  acc  # Base case
end

defp sum([head | tail], acc) do
  sum(tail, acc + head)  # Last operation is the recursive call!
end
```

**The Difference:**
- Non-tail version builds up a call stack: `1 + (2 + (3 + ...))`
- Tail version just updates the accumulator and reuses the frame

For most code, **use the accumulator pattern**. It's both more efficient AND makes you think clearly about the algorithm.

---

## 5️⃣ When to Use Recursion vs Enum

### Use Recursion When:
- You need **custom control flow** (early exits, complex patterns)
- The algorithm is **fundamentally recursive** (tree traversal)
- You want to **build a new collection** efficiently

### Use Enum When:
- You're doing **standard operations** (map, filter, reduce)
- You want **readable, concise code**
- Performance doesn't require micro-optimizations

**Real Talk:** Most of your list processing should use `Enum`, not manual recursion.

```elixir
# Write this:
Enum.map([1, 2, 3], &(&1 * 2))

# Not this:
def map_custom(list, func) do
  map_custom(list, func, [])
end
# ... 8 more lines
```

**However**, understanding recursion teaches you **how Enum works under the hood**. And sometimes you need custom logic that doesn't fit the standard patterns.

---

## 6️⃣ Recursion with Multiple Cases

Not all recursion is about lists. You can recurse on any data structure:

### Recursion on Trees

```elixir
defmodule TreeOps do
  # Tree structure: {:node, value, left_subtree, right_subtree}
  # Or: :leaf for empty

  def sum(:leaf) do
    0
  end

  def sum({:node, value, left, right}) do
    value + sum(left) + sum(right)
  end

  def map(:leaf, _func) do
    :leaf
  end

  def map({:node, value, left, right}, func) do
    {:node, func.(value), map(left, func), map(right, func)}
  end
end
```

### Fibonacci (Classic, But Inefficient!)

```elixir
def fib(n) when n <= 1 do
  n
end

def fib(n) do
  fib(n - 1) + fib(n - 2)
end

fib(10)  # => 55, but recalculates many times
```

Better approach (memoization):

```elixir
def fib_fast(n) do
  fib_fast(n, %{})
end

defp fib_fast(n, memo) when is_map_key(memo, n) do
  memo[n]
end

defp fib_fast(n, _memo) when n <= 1 do
  n
end

defp fib_fast(n, memo) do
  result1 = fib_fast(n - 1, memo)
  memo = Map.put(memo, n - 1, result1)

  result2 = fib_fast(n - 2, memo)
  memo = Map.put(memo, n - 2, result2)

  result1 + result2
end
```

---

## 🧠 Mental Models

### Recursion is "Divide and Conquer"

```
def process(list):
  if list is empty:
    return base_result
  else:
    return combine(head, process(tail))
```

Every recursive function can be thought of this way:
1. **Split** the input into a head and tail (or parts)
2. **Process** the head
3. **Combine** with the result of recursing on the tail

### Accumulator is a Pattern, Not an Optimization

Think of the accumulator as **"what I've collected so far"**:

```
process([1, 2, 3], [])       # Start: collected nothing
process([2, 3], [1])         # Collected 1
process([3], [2, 1])         # Collected 2, 1
process([], [3, 2, 1])       # Collected 3, 2, 1 — done!
```

---

## 🔑 Key Insights

1. **Every recursive function needs a base case**
   - This is what prevents infinite recursion
   - Usually `[]` for lists, or a numeric boundary

2. **Pattern match to naturally express base vs. recursive cases**
   - `def process([])` — base case
   - `def process([head | tail])` — recursive case
   - No if/else pollution

3. **Use accumulator pattern for efficiency**
   - Builds results forward, not backward
   - Makes code clearer and faster
   - Often enables tail recursion

4. **Recursion + immutability = no side effects**
   - Each call is independent
   - Reasoning about code is much easier
   - Parallelization becomes possible

5. **Most of the time, use Enum**
   - Recursion is powerful but not always necessary
   - Know how to write it, use it when needed
   - Respect the standard library

6. **Recursion teaches you how Elixir thinks**
   - Lists are recursive structures
   - Functions are composed recursively
   - This is the foundation of functional programming
