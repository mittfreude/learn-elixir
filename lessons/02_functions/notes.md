# Lesson 2: Functions & Pattern Matching

## 🎯 Big Picture

In imperative languages (JavaScript, Python, Java), you control flow with `if/else` and `switch` statements.

In Elixir, you control flow with **functions** and **pattern matching**. Every conditional is actually just pattern matching on function heads.

This is not just syntax — it fundamentally changes how you write code. You'll write **less code**, **fewer bugs**, and **clearer intent**.

---

## 1️⃣ Named Functions

### Basic Structure

```elixir
defmodule Math do
  def add(a, b) do
    a + b
  end
end

Math.add(2, 3)  # => 5
```

Or as a one-liner:

```elixir
def add(a, b), do: a + b
```

### Key Points
- Functions live in **modules** (we'll cover modules later)
- `def` defines a public function; `defp` defines private
- Functions can take 0 to many arguments
- **Everything is an expression** — the last value is returned

---

## 2️⃣ Pattern Matching in Function Heads

This is where the magic starts. Instead of writing:

```elixir
# JavaScript-style
function greet(user) {
  if (user.role === "admin") {
    return `Welcome, admin ${user.name}!`;
  } else if (user.role === "user") {
    return `Hello, ${user.name}!`;
  }
}
```

You write:

```elixir
# Elixir-style
def greet(%{role: :admin, name: name}) do
  "Welcome, admin #{name}!"
end

def greet(%{role: :user, name: name}) do
  "Hello, #{name}!"
end

def greet(%{name: name}) do
  "Hi, #{name}!"
end
```

**The benefit:** 
- Elixir tries each clause **top to bottom**
- If a clause matches, that's the one that runs
- If none match, you get a `FunctionClauseError` — bugs caught at the source!
- The intent is crystal clear: "Here's what happens for admins, here's what happens for users..."

### Multiple Clauses with Different Arities

You can have different numbers of arguments:

```elixir
def describe(x) do
  "Single arg: #{x}"
end

def describe(x, y) do
  "Two args: #{x} and #{y}"
end

describe(1)      # => "Single arg: 1"
describe(1, 2)   # => "Two args: 1 and 2"
```

---

## 3️⃣ Guards: Adding Logic to Pattern Matching

Pattern matching is powerful, but sometimes you need **more specific conditions**.

Enter **guards** with the `when` keyword:

```elixir
def can_vote(age) when age >= 18 do
  "Yes, you can vote!"
end

def can_vote(age) when age < 18 do
  "Sorry, too young."
end
```

Guards can use: `>`, `<`, `>=`, `<=`, `==`, `!=`, `is_atom/1`, `is_integer/1`, `is_list/1`, etc.

```elixir
def classify(n) when is_integer(n) and n > 0 do
  "positive integer"
end

def classify(n) when is_integer(n) and n < 0 do
  "negative integer"
end

def classify(0) do
  "zero"
end

def classify(n) when is_float(n) do
  "float"
end
```

---

## 4️⃣ Anonymous Functions

Functions as values. This is where higher-order programming shines:

```elixir
# Define an anonymous function
add = fn a, b -> a + b end

add.(2, 3)  # => 5 (note the dot!)

# Pass it to other functions
Enum.map([1, 2, 3], fn x -> x * 2 end)  # => [2, 4, 6]

# Store in a variable and reuse
double = fn x -> x * 2 end
triple = fn x -> x * 3 end

Enum.map([1, 2, 3], double)  # => [2, 4, 6]
Enum.map([1, 2, 3], triple)  # => [3, 6, 9]
```

### Closures: Functions Capturing Their Environment

```elixir
multiplier = fn x ->
  fn y -> x * y end  # Captures x from outer scope
end

times_two = multiplier.(2)
times_three = multiplier.(3)

times_two.(5)    # => 10
times_three.(5)  # => 15
```

This is the foundation of **currying** and **function composition**.

---

## 5️⃣ The `&` Shorthand

Elixir provides a concise shorthand for simple anonymous functions:

```elixir
# Long form
Enum.map([1, 2, 3], fn x -> x * 2 end)

# Short form
Enum.map([1, 2, 3], &(&1 * 2))

# Even simpler for existing functions
Enum.map([1, 2, 3], &(String.upcase/1))  # No, wait...
Enum.map(["a", "b", "c"], &String.upcase/1)  # Better!
```

The `&1`, `&2` etc. refer to the first, second arguments.

---

## 6️⃣ Default Arguments

```elixir
def greet(name, greeting \\ "Hello") do
  "#{greeting}, #{name}!"
end

greet("Alice")               # => "Hello, Alice!"
greet("Bob", "Hey")          # => "Hey, Bob!"
```

**Important:** Default arguments must come at the **end** of the parameter list.

---

## 7️⃣ The `with` Expression

When you have **multiple steps that might fail**, `with` is cleaner than nested pattern matching:

```elixir
# Instead of:
case parse_user(data) do
  {:ok, user} ->
    case validate_user(user) do
      {:ok, validated} ->
        case save_user(validated) do
          {:ok, result} -> result
          {:error, reason} -> {:error, reason}
        end
      {:error, reason} -> {:error, reason}
    end
  {:error, reason} -> {:error, reason}
end

# Use with:
with {:ok, user} <- parse_user(data),
     {:ok, validated} <- validate_user(user),
     {:ok, result} <- save_user(validated) do
  result
else
  {:error, reason} -> {:error, reason}
end
```

This reads like a sequence of steps, and any failure short-circuits to the `else` clause.

---

## 🧠 Mental Models

### Pattern Matching as Control Flow
Don't think of pattern matching as "unpacking data". Think of it as **routing**:
- "Is this a tuple with `:ok` as the first element? Route it here."
- "Is this an integer greater than 0? Route it here."
- "None of the above? Error!"

### Function Clauses as Case Statements
```elixir
# Don't write:
def process(data) do
  if data.type == :user do
    ...
  else if data.type == :admin do
    ...
  end
end

# Write:
def process(%{type: :user} = data) do
  ...
end

def process(%{type: :admin} = data) do
  ...
end
```

The second version is **more declarative, more readable, more type-safe**.

---

## 🔑 Key Insights

1. **Pattern matching in function heads replaces most if/else logic**
   - Cleaner, safer, more intent-revealing

2. **Multiple function clauses are tried top-to-bottom**
   - Order matters! Put specific cases first, general cases last

3. **Guards extend pattern matching**
   - For conditions that can't be expressed in patterns alone

4. **Anonymous functions and `&` syntax unlock higher-order programming**
   - Passing logic around, composing functions, building abstractions

5. **`with` is your friend for multi-step operations**
   - Replaces deeply nested pattern matching with readable pipelines
