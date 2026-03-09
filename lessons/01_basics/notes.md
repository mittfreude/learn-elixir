# Lesson 1: The Basics — Types, Variables & Pattern Matching

## 🧠 Core Philosophy
Elixir is a **functional** language. This means:
- **Data is immutable** — you never change data, you transform it into new data.
- **Functions are first-class** — you pass them around like any other value.
- **Pattern matching** replaces assignment — `=` doesn't mean "assign", it means "match".

---

## 📦 Basic Data Types

| Type         | Example                        | Notes                              |
|-------------|--------------------------------|------------------------------------|
| Integer     | `42`, `1_000_000`              | Arbitrary precision (no overflow!) |
| Float       | `3.14`, `1.0e-10`             | 64-bit double precision            |
| Atom        | `:ok`, `:error`, `true`       | Named constants (like symbols)     |
| String      | `"hello"`                      | UTF-8 encoded binaries             |
| Boolean     | `true`, `false`               | Actually atoms! `true == :true`    |
| Nil         | `nil`                          | Also an atom! `nil == :nil`        |
| List        | `[1, 2, 3]`                   | Linked lists (not arrays!)         |
| Tuple       | `{:ok, "value"}`              | Fixed-size, contiguous memory      |
| Map         | `%{name: "Ada", age: 36}`     | Key-value store                    |

---

## 🔑 Key Insight #1: Pattern Matching

In most languages, `=` means "put this value into this variable."
In Elixir, `=` is the **match operator**. It tries to make the left side match the right side.

```elixir
# This doesn't "assign" 42 to x.
# It MATCHES x to 42. Since x is unbound, it binds to 42.
x = 42

# This works because both sides match:
42 = x  # => 42

# This FAILS because 43 ≠ 42:
# 43 = x  # => ** (MatchError)
```

### Why does this matter?
Because you can **destructure** data effortlessly:

```elixir
# Destructure a tuple
{status, message} = {:ok, "Success!"}
# status  => :ok
# message => "Success!"

# Destructure a list
[head | tail] = [1, 2, 3, 4]
# head => 1
# tail => [2, 3, 4]

# Destructure a map
%{name: name} = %{name: "Ada", age: 36}
# name => "Ada"
```

---

## 🔑 Key Insight #2: The Pin Operator `^`

Once a variable is bound, you can use `^` to match against its current value
(instead of rebinding it):

```elixir
x = 42
^x = 42   # => 42 (matches!)
# ^x = 99  # => ** (MatchError) because x is 42, not 99
```

---

## 🔑 Key Insight #3: Immutability

Data never changes in place. Every "modification" creates new data:

```elixir
list = [1, 2, 3]
new_list = [0 | list]   # => [0, 1, 2, 3]
# list is still [1, 2, 3] — untouched!
```

This sounds expensive, but Elixir uses **structural sharing** under the hood
to make this very efficient.

---

## 🔑 Key Insight #4: Atoms

Atoms are constants where their name IS their value. They're used everywhere:

```elixir
:ok           # Success indicator
:error        # Error indicator
true          # Same as :true
false         # Same as :false
nil           # Same as :nil
:my_module    # Module-like reference

# Common pattern: tagged tuples
{:ok, result}     # Operation succeeded
{:error, reason}  # Operation failed
```

---

## 💡 Mental Model

Think of Elixir like a **pipeline** or **assembly line**:
- Data flows in one direction
- Each function transforms data and passes it to the next
- Nothing is modified in place — only new things are created
- If something goes wrong, you get a clear signal (`:error`)

This is the foundation for everything else. Master this, and the rest flows naturally.
