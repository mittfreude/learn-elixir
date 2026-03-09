# ============================================
# Lesson 4: EXAMPLES — Recursion
# Run with: elixir examples.exs
# ============================================

IO.puts("=" |> String.duplicate(60))
IO.puts("  LESSON 4: RECURSION")
IO.puts("=" |> String.duplicate(60))

# ============================================
# 1. BASIC RECURSION: SUM
# ============================================
IO.puts("\n--- 1. Basic Recursion: Sum ---")

defmodule Recursion do
  def sum([]) do
    0
  end

  def sum([head | tail]) do
    head + sum(tail)
  end

  # ============================================
  # 2. RECURSION: LENGTH
  # ============================================
  def length_custom([]) do
    0
  end

  def length_custom([_head | tail]) do
    1 + length_custom(tail)
  end

  # ============================================
  # 3. RECURSION: REVERSE (NAIVE)
  # ============================================
  def reverse_naive([]) do
    []
  end

  def reverse_naive([head | tail]) do
    reverse_naive(tail) ++ [head]
  end

  # ============================================
  # 4. RECURSION: REVERSE (EFFICIENT WITH ACCUMULATOR)
  # ============================================
  def reverse(list) do
    reverse(list, [])
  end

  defp reverse([], acc) do
    acc
  end

  defp reverse([head | tail], acc) do
    reverse(tail, [head | acc])
  end

  # ============================================
  # 5. RECURSION: MAP
  # ============================================
  def map_custom(list, func) do
    map_custom(list, func, [])
  end

  defp map_custom([], _func, acc) do
    Enum.reverse(acc)
  end

  defp map_custom([head | tail], func, acc) do
    map_custom(tail, func, [func.(head) | acc])
  end

  # ============================================
  # 6. RECURSION: FILTER
  # ============================================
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
      filter_custom(tail, pred, acc)
    end
  end

  # ============================================
  # 7. RECURSION: FIND (EARLY EXIT)
  # ============================================
  def find([], _pred) do
    nil
  end

  def find([head | tail], pred) do
    if pred.(head) do
      head  # Found it! Early exit (no need to recurse further)
    else
      find(tail, pred)
    end
  end

  # ============================================
  # 8. RECURSION: ALL? (BOOLEAN CHECK)
  # ============================================
  def all?([], _pred) do
    true
  end

  def all?([head | tail], pred) do
    if pred.(head) do
      all?(tail, pred)  # All so far, check the rest
    else
      false  # Found one that doesn't match, short-circuit
    end
  end

  # ============================================
  # 9. RECURSION: COUNT MATCHING
  # ============================================
  def count_matching(list, pred) do
    count_matching(list, pred, 0)
  end

  defp count_matching([], _pred, acc) do
    acc
  end

  defp count_matching([head | tail], pred, acc) do
    new_acc = if pred.(head), do: acc + 1, else: acc
    count_matching(tail, pred, new_acc)
  end

  # ============================================
  # 10. TAIL RECURSION EXAMPLE: SUM (EFFICIENT)
  # ============================================
  def sum_tail_recursive(list) do
    sum_tail_recursive(list, 0)
  end

  defp sum_tail_recursive([], acc) do
    acc
  end

  defp sum_tail_recursive([head | tail], acc) do
    sum_tail_recursive(tail, acc + head)  # Tail recursive
  end
end

# Test the examples
IO.puts("Sum [1, 2, 3, 4, 5]: #{Recursion.sum([1, 2, 3, 4, 5])}")
IO.puts("Length [a, b, c]: #{Recursion.length_custom([:a, :b, :c])}")

naive_rev = Recursion.reverse_naive([1, 2, 3, 4])
IO.puts("Reverse (naive) [1,2,3,4]: #{inspect(naive_rev)}")

efficient_rev = Recursion.reverse([1, 2, 3, 4])
IO.puts("Reverse (efficient) [1,2,3,4]: #{inspect(efficient_rev)}")

mapped = Recursion.map_custom([1, 2, 3, 4], &(&1 * 2))
IO.puts("Map (*2) [1,2,3,4]: #{inspect(mapped)}")

filtered = Recursion.filter_custom([1, 2, 3, 4, 5], &(&1 > 2))
IO.puts("Filter (> 2) [1,2,3,4,5]: #{inspect(filtered)}")

found = Recursion.find([1, 2, 3, 4, 5], &(&1 == 3))
IO.puts("Find 3: #{found}")

all_positive = Recursion.all?([1, 2, 3, 4, 5], &(&1 > 0))
IO.puts("All positive [1,2,3,4,5]: #{all_positive}")

all_even = Recursion.all?([2, 4, 6, 5], &(rem(&1, 2) == 0))
IO.puts("All even [2,4,6,5]: #{all_even}")

count = Recursion.count_matching([1, 2, 3, 4, 5], &(&1 > 2))
IO.puts("Count (> 2) [1,2,3,4,5]: #{count}")

sum_tail = Recursion.sum_tail_recursive([1, 2, 3, 4, 5])
IO.puts("Sum (tail recursive) [1,2,3,4,5]: #{sum_tail}")

# ============================================
# PRACTICAL: RECURSIVE QUICKSORT
# ============================================
IO.puts("\n--- 2. Practical: Quicksort ---")

defmodule QuickSort do
  def sort([]) do
    []
  end

  def sort([pivot | rest]) do
    smaller = Enum.filter(rest, &(&1 <= pivot))
    larger = Enum.filter(rest, &(&1 > pivot))

    sort(smaller) ++ [pivot] ++ sort(larger)
  end
end

unsorted = [3, 1, 4, 1, 5, 9, 2, 6]
sorted = QuickSort.sort(unsorted)
IO.puts("Sorted: #{inspect(sorted)}")

# ============================================
# RECURSION WITH MULTIPLE CLAUSES
# ============================================
IO.puts("\n--- 3. Recursion with Multiple Clauses ---")

defmodule TreeOps do
  # Tree: :leaf or {:node, value, left, right}

  def sum(:leaf) do
    0
  end

  def sum({:node, value, left, right}) do
    value + sum(left) + sum(right)
  end

  def depth(:leaf) do
    0
  end

  def depth({:node, _value, left, right}) do
    1 + max(depth(left), depth(right))
  end
end

# Build a small tree
tree = {:node, 1, {:node, 2, :leaf, :leaf}, {:node, 3, :leaf, {:node, 4, :leaf, :leaf}}}

IO.puts("Tree sum: #{TreeOps.sum(tree)}")
IO.puts("Tree depth: #{TreeOps.depth(tree)}")

# ============================================
# PERFORMANCE: NAIVE REVERSE vs ACCUMULATOR
# ============================================
IO.puts("\n--- 4. Performance: Naive vs Accumulator ---")

large_list = 1..100 |> Enum.to_list()

{time_naive, _} = :timer.tc(fn -> Recursion.reverse_naive(large_list) end)
{time_acc, _} = :timer.tc(fn -> Recursion.reverse(large_list) end)

IO.puts("Naive reverse 100 items: #{time_naive}μs")
IO.puts("Accumulator reverse 100 items: #{time_acc}μs")
IO.puts("(Accumulator is much faster!)")

IO.puts("\n✅ Lesson 4 examples complete!")
