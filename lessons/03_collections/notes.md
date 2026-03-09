# Lesson 3: Collections — Lists & Tuples

## 🎯 Big Picture

In Elixir, you don't have arrays like other languages. Instead:
- **Lists** are **linked lists** — optimized for head access and recursion
- **Tuples** are **fixed-size collections** — optimized for fast element access and pattern matching

Understanding the difference between them is **critical** for writing efficient Elixir.

---

## 1️⃣ Lists — The Fundamental Data Structure

### How Lists Work

Lists are **linked lists**:
```
[1, 2, 3]  ≈  {1, pointer_to_rest}
               |
               {2, pointer_to_rest}
               |
               {3, pointer_to_empty}
```

Each element points to the next. This means:
- ✅ **Fast** to get the head (first element) — O(1)
- ✅ **Fast** to prepend (add to front) — O(1)
- ❌ **Slow** to get an arbitrary element — O(n)
- ❌ **Slow** to get the length — O(n) (Elixir has to count!)

### The Head | Tail Pattern

```elixir
[head | tail] = [1, 2, 3, 4, 5]
# head  => 1
# tail  => [2, 3, 4, 5]

[a, b | rest] = [1, 2, 3, 4]
# a    => 1
# b    => 2
# rest => [3, 4]

# Prepending (very efficient!)
new_list = [0 | [1, 2, 3]]  # => [0, 1, 2, 3]
```

**Mental shift:** Don't think of lists as `[1, 2, 3]`. Think of them as **recursive structures** built with `[head | tail]`.

### Building Lists

```elixir
# Literal
[1, 2, 3]

# Prepending (efficient)
[1 | [2, 3]]          # => [1, 2, 3]
[1, 2 | [3]]          # => [1, 2, 3]

# Appending (inefficient — O(n))
[1, 2] ++ [3, 4]      # => [1, 2, 3, 4]

# Subtracting (rarely used)
[1, 2, 3] -- [2]      # => [1, 3]
```

### List Operations from the Standard Library

```elixir
list = [1, 2, 3, 4, 5]

# Access
length(list)              # O(n) — has to count!
hd(list)                  # => 1 (head)
tl(list)                  # => [2, 3, 4, 5] (tail)
Enum.at(list, 2)          # => 3 (index, O(n))

# Transformation
Enum.map(list, &(&1 * 2))      # => [2, 4, 6, 8, 10]
Enum.filter(list, &(&1 > 2))   # => [3, 4, 5]
Enum.sum(list)                 # => 15

# Combination
Enum.zip([1, 2], [:a, :b])     # => [{1, :a}, {2, :b}]
Enum.reduce(list, 0, &+/2)     # => 15 (sum via recursion)
```

---

## 2️⃣ Tuples — Fixed-Size Collections

### How Tuples Work

Tuples are **contiguous blocks of memory**:
```
{1, 2, 3}  ≈  [ptr1, ptr2, ptr3]  (in memory)
```

This means:
- ✅ **O(1)** to access any element: `elem(tuple, 1)`
- ✅ **O(1)** to get size: `tuple_size(tuple)`
- ✅ **Great for pattern matching** — structure is fixed
- ❌ **Inefficient to modify** — creates a whole new tuple
- ❌ **Fixed size** — can't add elements

### When to Use Tuples

1. **Fixed, small collections**
   ```elixir
   {:ok, "result"}      # Success/failure pair
   {x, y, z}            # 3D coordinates
   {:person, "Ada", 36} # Tagged data
   ```

2. **Return values** (especially with tagged pairs)
   ```elixir
   {:ok, data}          # Success
   {:error, reason}     # Failure
   ```

3. **Pattern matching in function heads**
   ```elixir
   def handle({:ok, value}) do ... end
   def handle({:error, reason}) do ... end
   ```

### Tuple Operations

```elixir
tuple = {:ok, "data", 200}

# Access
elem(tuple, 1)              # => "data"
tuple_size(tuple)           # => 3

# Modification (creates a new tuple)
put_elem(tuple, 1, "new")   # => {:ok, "new", 200}

# Conversion
Tuple.to_list(tuple)        # => [:ok, "data", 200]
List.to_tuple([1, 2, 3])    # => {1, 2, 3}
```

---

## 3️⃣ Lists vs. Tuples: Decision Guide

| Operation | List | Tuple | Use Case |
|-----------|------|-------|----------|
| Head access | O(1) | N/A | ✅ Lists |
| Random access | O(n) | O(1) | Tuples when you need `[2]` |
| Length | O(n) | O(1) | Tuples if you check size |
| Prepend | O(1) | N/A | ✅ Lists |
| Append | O(n) | N/A | Avoid! Use prepend |
| Fixed size | No | Yes | ✅ Tuples for APIs |
| Iteration | Natural | Less natural | ✅ Lists |
| Pattern matching | Yes | Yes | Either works |

### Decision Tree

```
"Do I have a fixed structure?"
  YES  → Use tuple: {:ok, value}, {x, y, z}
  NO   ↓

"Will I iterate or process sequentially?"
  YES  → Use list: [1, 2, 3, ...]
  NO   ↓

"Do I need random access?"
  YES  → Use tuple
  NO   → Use list (simpler)
```

---

## 4️⃣ Common List Patterns

### Pattern 1: Map Over a List

```elixir
# Functional (preferred)
Enum.map([1, 2, 3], &(&1 * 2))  # => [2, 4, 6]

# Recursive (you'll learn this in Lesson 4)
def map_custom([], _func), do: []
def map_custom([head | tail], func) do
  [func.(head) | map_custom(tail, func)]
end
```

### Pattern 2: Filter a List

```elixir
# Functional
Enum.filter([1, 2, 3, 4], &(&1 > 2))  # => [3, 4]

# Recursive
def filter_custom([], _pred), do: []
def filter_custom([head | tail], pred) do
  if pred.(head) do
    [head | filter_custom(tail, pred)]
  else
    filter_custom(tail, pred)
  end
end
```

### Pattern 3: Fold/Reduce — Combine All Elements

```elixir
# Sum
Enum.reduce([1, 2, 3, 4], 0, &+/2)         # => 10

# Concatenate strings
Enum.reduce(["a", "b", "c"], "", &<>/2)    # => "abc"

# Build a map from a list of tuples
Enum.reduce([{:a, 1}, {:b, 2}], %{}, fn {k, v}, acc ->
  Map.put(acc, k, v)
end)
# => %{a: 1, b: 2}
```

### Pattern 4: Comprehensions

List comprehensions are **elegant syntax** for creating lists:

```elixir
# Simple map
[x * 2 | x <- [1, 2, 3]]       # => [2, 4, 6]

# With filter
[x | x <- [1, 2, 3, 4], x > 2]  # => [3, 4]

# Nested
for x <- [1, 2], y <- [10, 20], do: {x, y}
# => [{1, 10}, {1, 20}, {2, 10}, {2, 20}]

# With multiple conditions
for n <- 1..10, rem(n, 2) == 0, do: n
# => [2, 4, 6, 8, 10]
```

---

## 5️⃣ Performance Considerations

### What's Efficient?

```elixir
# ✅ Good — O(1)
[new | existing_list]

# ✅ Good — O(n) but necessary
Enum.map(list, func)

# ✅ Good — O(n) but returns quickly
Enum.filter(list, pred)

# ❌ Bad — O(n)
Enum.at(list, 10)      # Use recursion or indexing with tuples

# ❌ Bad — O(n)
list ++ [item]         # Use [item | list] and reverse at the end

# ❌ Bad — O(n)
length(list)           # Don't count unless necessary!
```

### Structural Sharing

Elixir uses **structural sharing** to make updates efficient:

```elixir
original = [1, 2, 3, 4, 5]
updated = [0 | original]   # Shares memory with original!
```

The new list doesn't copy 1-5; it just points to the old list. This is why Elixir can be both immutable AND efficient.

---

## 🧠 Mental Models

### Lists = Recursion

Don't think of lists as a whole. Think recursively:
```
def sum([]), do: 0
def sum([h | t]), do: h + sum(t)
```

This is **natural** for Elixir. Lists are built for this.

### Tuples = Structure

Think of tuples as **structured data** with a fixed schema:
```
{:ok, value}    # 2-element result
{x, y, z}       # 3D point
{:person, name, age}  # Tagged record
```

### Head vs. Tail

Always ask: "Do I need to process the list **sequentially from the front**, or access **arbitrary elements**?"
- Sequential → Lists + recursion
- Random access → Tuples or maps

---

## 🔑 Key Insights

1. **Lists are linked lists, not arrays**
   - Head access is fast, random access is slow
   - Build lists by prepending, not appending

2. **Tuples are fixed-size**
   - Perfect for patterns and structured data
   - Use `{:ok, value}` not `{:ok => value}`

3. **`[head | tail]` is the fundamental list operation**
   - This is how you think recursively
   - This is how you iterate efficiently

4. **Comprehensions are elegant but not necessary**
   - `[x * 2 | x <- list]` is nice syntax
   - But `Enum.map(list, &(&1 * 2))` is equally good

5. **`Enum` is your friend**
   - `map`, `filter`, `reduce` do 95% of what you need
   - Learn these, not complex recursive logic
