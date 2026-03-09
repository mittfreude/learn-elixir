# Lesson 5: Advanced Pattern Matching

## 🎯 Big Picture

You've learned the basics: `[head | tail]`, tuple destructuring, guards. Now it's time to master **advanced pattern matching** — the real power of Elixir.

Advanced pattern matching lets you:
- **Validate data structure** while extracting values
- **Control flow** through function clauses
- **Prevent bugs** by catching invalid inputs
- **Write declarative, not imperative** code

---

## 1️⃣ Nested Pattern Matching

### Matching Multiple Levels Deep

```elixir
# Extract deeply nested data in one operation
{:ok, %{user: %{name: name, email: email}}} = {:ok, %{user: %{name: "Alice", email: "alice@example.com"}}}
# name => "Alice"
# email => "alice@example.com"

# Without pattern matching, you'd write:
result = {:ok, %{user: %{name: "Alice", email: "alice@example.com"}}}
case result do
  {:ok, data} ->
    user = data[:user]
    name = user[:name]
    email = user[:email]
    # ... now do something
end
```

### Partial Matching (You Don't Need All Keys)

```elixir
# Match only the keys you care about
%{name: name, _ignore_rest: _} = %{name: "Bob", age: 30, role: "admin"}
# name => "Bob", age and role are ignored

# Even simpler: just ignore them
%{name: name} = %{name: "Bob", age: 30, role: "admin"}
# name => "Bob" (Elixir ignores extra keys in maps)
```

### Lists with Known Structure

```elixir
# Match lists with specific shapes
[first, second, third | rest] = [1, 2, 3, 4, 5, 6]
# first => 1
# second => 2
# third => 3
# rest => [4, 5, 6]

# Single element list
[only] = [42]

# At least two elements
[a, b | _] = [1, 2, 3, 4]

# Empty list
[] = []
```

---

## 2️⃣ Pattern Matching in Function Clauses

### Multiple Clauses for Different Structures

```elixir
def process({:user, name}) do
  "User: #{name}"
end

def process({:admin, name, level}) do
  "Admin: #{name} (level #{level})"
end

def process({:guest}) do
  "Guest user"
end

process({:user, "Alice"})              # => "User: Alice"
process({:admin, "Bob", 5})            # => "Admin: Bob (level 5)"
process({:guest})                      # => "Guest user"
```

### Multiple Clauses with Guards

```elixir
def classify({:payment, amount}) when amount > 0 do
  "Income: #{amount}"
end

def classify({:payment, amount}) when amount < 0 do
  "Expense: #{-amount}"
end

def classify({:payment, 0}) do
  "Neutral"
end

def classify(_other) do
  "Unknown"
end
```

### Different Arities with Different Logic

```elixir
def format([]) do
  "(empty)"
end

def format([single]) do
  "One: #{single}"
end

def format([first, second]) do
  "Two: #{first}, #{second}"
end

def format([first | rest]) do
  "First: #{first}, plus #{length(rest)} more"
end

format([])           # => "(empty)"
format([1])          # => "One: 1"
format([1, 2])       # => "Two: 1, 2"
format([1, 2, 3])    # => "First: 1, plus 2 more"
```

---

## 3️⃣ Combining Pattern Matching, Guards, and Recursion

The real power emerges when you combine all three:

```elixir
defmodule DataProcessor do
  # Process a response tuple
  def handle_response({:ok, data}) do
    "Processing: #{inspect(data)}"
  end

  def handle_response({:error, reason}) do
    "Error: #{reason}"
  end

  # Process a list of items with pattern matching
  def process_list([]), do: []

  def process_list([{:valid, item} | rest]) do
    [item | process_list(rest)]
  end

  def process_list([{:invalid, _} | rest]) do
    process_list(rest)  # Skip invalid items
  end

  # Process with guards for additional validation
  def validate_user(%{age: age, email: email}) when age >= 18 and is_binary(email) do
    {:ok, "Valid adult"}
  end

  def validate_user(%{age: age}) when age < 18 do
    {:error, "Minor"}
  end

  def validate_user(_invalid_data) do
    {:error, "Invalid user data"}
  end
end
```

---

## 4️⃣ The Pin Operator `^` (Revisited)

### Matching Against a Known Value

```elixir
expected_status = :ok

# This will only match if the tuple's first element is :ok
def result_handler({^expected_status, value}) do
  "Success: #{value}"
end
```

### Real-World Example: Protocol Dispatcher

```elixir
def dispatch_message({protocol, payload}) do
  tcp_protocol = :tcp
  udp_protocol = :udp

  case {protocol, payload} do
    {^tcp_protocol, data} ->
      send_over_tcp(data)

    {^udp_protocol, data} ->
      send_over_udp(data)

    other ->
      {:error, "Unknown protocol: #{inspect(other)}"}
  end
end
```

---

## 5️⃣ Pattern Matching with Maps

### Atom Keys vs String Keys

```elixir
# Atom keys (common in Elixir)
%{name: name, age: age} = %{name: "Alice", age: 30}

# String keys (common from JSON)
%{"name" => name, "age" => age} = %{"name" => "Bob", "age" => 25}

# Mixed (possible but unusual)
%{name: name, "email" => email} = %{name: "Charlie", "email" => "charlie@example.com"}
```

### The `as` Pattern (Elixir 1.11+)

```elixir
# Bind the whole map while extracting values
{:ok, %{user: user} = response} = {:ok, %{user: %{name: "Ada"}, status: 200}}
# Now 'user' is %{name: "Ada"}
# And 'response' is the whole map %{user: %{name: "Ada"}, status: 200}
```

---

## 6️⃣ Pattern Matching in Comprehensions

```elixir
data = [
  {:ok, 1},
  {:error, "bad"},
  {:ok, 2},
  {:error, "worse"}
]

# Extract only ok values
values = [v for {:ok, v} <- data]
# => [1, 2]

# Count errors
errors = [e for {:error, e} <- data]
# => ["bad", "worse"]

# With guards
large = [x for x <- 1..100, rem(x, 2) == 0, x > 50]
# => [52, 54, 56, ..., 100]
```

---

## 7️⃣ Pattern Matching Function Arguments

### Directly Destructure in Parameters

```elixir
def greet({first_name, last_name}) do
  "Hello, #{first_name} #{last_name}!"
end

def get_user_role(%{role: role}), do: role

def sum_pair({a, b}), do: a + b

def process_list([h | t]) do
  IO.puts("Head: #{h}, Tail length: #{length(t)}")
end
```

### With Multiple Clauses

```elixir
def handle_data([]), do: "Empty"
def handle_data([x]), do: "Single: #{x}"
def handle_data([x, y]), do: "Pair: #{x}, #{y}"
def handle_data([x, y | rest]), do: "Multiple: #{x}, #{y}, and #{length(rest)} more"
```

---

## 8️⃣ Common Pitfalls and How to Avoid Them

### Pitfall 1: Order Matters!

```elixir
# WRONG: Catch-all first
def process(_), do: "Anything"
def process([]), do: "Empty"     # This will NEVER match!

# RIGHT: Specific first
def process([]), do: "Empty"
def process(_), do: "Anything"
```

### Pitfall 2: Missing Base Case in Recursion

```elixir
# WRONG: Crashes on empty list
def sum([head | tail]) do
  head + sum(tail)  # What happens when tail is []?
end

# RIGHT: Always have a base case
def sum([]), do: 0
def sum([head | tail]) do
  head + sum(tail)
end
```

### Pitfall 3: Partial Pattern Matches with Maps

```elixir
# This works (extra keys are OK)
%{name: name} = %{name: "Alice", age: 30}

# But this CRASHES (wrong structure)
# %{name: name, extra_required_key: x} = %{name: "Alice"}
# => MatchError

# Use guards to handle missing keys
def safe_extract(%{name: name} = user) when is_map(user) do
  name
end
```

---

## 9️⃣ Real-World Example: API Response Handler

```elixir
defmodule APIHandler do
  def handle_response({:ok, %{"status" => status, "data" => data}}) when status in ["200", "201"] do
    {:ok, process_data(data)}
  end

  def handle_response({:ok, %{"status" => status, "error" => error}}) when status in ["400", "401"] do
    {:error, "Client error: #{error}"}
  end

  def handle_response({:ok, %{"status" => status}}) when status in ["500", "502", "503"] do
    {:error, "Server error"}
  end

  def handle_response({:error, reason}) do
    {:error, "Network error: #{reason}"}
  end

  def handle_response(unexpected) do
    {:error, "Unexpected response: #{inspect(unexpected)}"}
  end

  defp process_data(data) do
    data  # Your data transformation logic
  end
end
```

---

## 🧠 Mental Models

### Pattern Matching as a Gatekeeper

Think of each pattern match as a **gate**:
- If data matches, the gate opens and you proceed
- If not, try the next clause
- If no clause matches, you get `FunctionClauseError`

This is **type checking** + **validation** + **unpacking** all in one!

### Patterns as Contracts

Each function clause is a **contract**:
```elixir
def handle({:ok, value}), do: ...     # "I handle success"
def handle({:error, reason}), do: ... # "I handle errors"
# If you get something else, it's an error!
```

---

## 🔑 Key Insights

1. **Pattern matching is validation + extraction**
   - You validate structure AND extract values simultaneously
   - Impossible states are caught immediately

2. **Order of clauses matters**
   - Most specific patterns first, general patterns last
   - The catch-all `_` should usually be last

3. **Guards add conditions that can't be expressed as patterns**
   - `is_atom/1`, `is_integer/1`, `>`, `<`, etc.
   - Combine with `and`/`or` for complex conditions

4. **Recursion + pattern matching = natural iteration**
   - No loops needed
   - Base case + recursive case is all you need

5. **Pin operator `^` lets you match against known values**
   - Useful for defensive programming
   - Makes intent clear: "This MUST be this value"

6. **Combining all techniques creates powerful, maintainable code**
   - Pattern matching in function heads
   - Guards for additional validation
   - Recursion for iteration
   - Result in code that reads like a specification

---

## 🚀 You Now Have All the Tools

You understand:
- ✅ **Functions** — named, anonymous, closures
- ✅ **Pattern matching** — destructuring, nested, with guards
- ✅ **Lists & tuples** — linked lists, fixed structures
- ✅ **Recursion** — base cases, accumulators, tail recursion
- ✅ **Advanced pattern matching** — real-world code patterns

These four pillars are the **foundation of Elixir mastery**. Everything else (modules, supervision trees, concurrency) builds on these concepts.

Now it's time to **combine them into real projects**. 🎯
