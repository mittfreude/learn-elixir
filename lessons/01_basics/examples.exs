# ============================================
# Lesson 1: EXAMPLES — Run this file with:
#   elixir examples.exs
# Or load it in IEx:
#   iex examples.exs
# ============================================

IO.puts("=" |> String.duplicate(50))
IO.puts("  LESSON 1: BASICS — TYPES & PATTERN MATCHING")
IO.puts("=" |> String.duplicate(50))

# --------------------------------------------------
# 1. BASIC TYPES
# --------------------------------------------------
IO.puts("\n--- Basic Types ---")

# Integers (arbitrary precision — no overflow!)
IO.puts("Integer: #{42}")
IO.puts("Big integer: #{1_000_000_000_000}")
IO.puts("Hex: #{0xFF}")          # => 255
IO.puts("Binary: #{0b1010}")     # => 10
IO.puts("Octal: #{0o777}")       # => 511

# Floats
IO.puts("Float: #{3.14}")
IO.puts("Scientific: #{1.0e-3}") # => 0.001

# Atoms — named constants
IO.puts("Atom: #{:hello}")
IO.puts("true is atom? #{is_atom(true)}")   # => true
IO.puts("nil is atom? #{is_atom(nil)}")     # => true

# Strings — UTF-8 binaries
greeting = "Hello, Elixir! 🧪"
IO.puts("String: #{greeting}")
IO.puts("String length: #{String.length(greeting)}")
IO.puts("Byte size: #{byte_size(greeting)}")  # Emoji takes more bytes!

# Booleans
IO.puts("true and false: #{true and false}")    # => false
IO.puts("true or false: #{true or false}")      # => true
IO.puts("not true: #{not true}")                # => false

# --------------------------------------------------
# 2. COLLECTIONS
# --------------------------------------------------
IO.puts("\n--- Collections ---")

# Lists (linked lists)
list = [1, 2, 3, 4, 5]
IO.puts("List: #{inspect(list)}")
IO.puts("Head: #{hd(list)}")        # => 1
IO.puts("Tail: #{inspect(tl(list))}") # => [2, 3, 4, 5]
IO.puts("Length: #{length(list)}")   # => 5

# Tuples (contiguous memory)
tuple = {:ok, "Hello", 42}
IO.puts("Tuple: #{inspect(tuple)}")
IO.puts("Element 0: #{elem(tuple, 0)}")   # => :ok
IO.puts("Tuple size: #{tuple_size(tuple)}") # => 3

# Maps (key-value)
person = %{name: "Ada Lovelace", age: 36, role: :programmer}
IO.puts("Map: #{inspect(person)}")
IO.puts("Name: #{person.name}")            # Dot syntax for atom keys
IO.puts("Age: #{person[:age]}")            # Bracket syntax

# Keyword lists (ordered list of {atom, value} tuples)
opts = [timeout: 5000, retries: 3]
IO.puts("Keyword list: #{inspect(opts)}")
IO.puts("Timeout: #{opts[:timeout]}")

# --------------------------------------------------
# 3. PATTERN MATCHING
# --------------------------------------------------
IO.puts("\n--- Pattern Matching ---")

# Simple match
x = 42
IO.puts("x = 42, then 42 = x => #{42 = x}")

# Tuple destructuring
{status, code, message} = {:ok, 200, "Success"}
IO.puts("Status: #{status}, Code: #{code}, Message: #{message}")

# List destructuring
[first, second | rest] = [10, 20, 30, 40, 50]
IO.puts("First: #{first}, Second: #{second}, Rest: #{inspect(rest)}")

# Map destructuring (partial match — you don't need all keys!)
%{name: name, role: role} = person
IO.puts("Extracted name: #{name}, role: #{role}")

# Ignoring values with underscore
{_, _, only_this} = {:ignored, :also_ignored, "I want this!"}
IO.puts("Only this: #{only_this}")

# --------------------------------------------------
# 4. PIN OPERATOR
# --------------------------------------------------
IO.puts("\n--- Pin Operator ---")

expected = :ok
{^expected, value} = {:ok, 42}
IO.puts("Pinned match succeeded! Value: #{value}")

# This would crash:
# {^expected, value} = {:error, "oops"}
# Because :error doesn't match the pinned :ok

# --------------------------------------------------
# 5. STRING INTERPOLATION & OPERATIONS
# --------------------------------------------------
IO.puts("\n--- Strings ---")

first_name = "José"
last_name = "Valim"
full_name = "#{first_name} #{last_name}"   # Interpolation
IO.puts("Creator of Elixir: #{full_name}")

# Concatenation
IO.puts("Hello" <> " " <> "World")

# Multi-line strings (heredocs)
haiku = """
Elixir flows free
Pattern matching guides the way
Functions transform all
"""
IO.puts(haiku)

# --------------------------------------------------
# 6. COMPARISON & TRUTHINESS
# --------------------------------------------------
IO.puts("\n--- Comparison ---")

IO.puts("1 == 1.0  => #{1 == 1.0}")     # => true  (value equality)
IO.puts("1 === 1.0 => #{1 === 1.0}")     # => false (strict equality)
IO.puts("1 != 2    => #{1 != 2}")        # => true
IO.puts("1 < 2     => #{1 < 2}")         # => true

# Truthiness: everything is truthy EXCEPT nil and false
IO.puts("\nTruthiness:")
IO.puts("0 is truthy? #{if 0, do: "yes", else: "no"}")         # => yes!
IO.puts("\"\" is truthy? #{if "", do: "yes", else: "no"}")      # => yes!
IO.puts("nil is truthy? #{if nil, do: "yes", else: "no"}")      # => no
IO.puts("false is truthy? #{if false, do: "yes", else: "no"}")  # => no

IO.puts("\n✅ Lesson 1 examples complete!")
