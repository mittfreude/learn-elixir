# 🧪 Master Elixir — Focused Curriculum

## 🎯 The Four Pillars of Elixir

This curriculum teaches **exactly what matters** to become proficient with Elixir:

| Pillar | Focus | Why |
|--------|-------|-----|
| **Functions & Pattern Matching** | Write logic through pattern matching, not conditionals | Replaces 90% of if/else logic |
| **Lists & Tuples** | Understand linked lists, when to use each, process data | Foundation of data processing |
| **Recursion** | Replace loops with recursive thinking | Elixir doesn't have loops |
| **Advanced Pattern Matching** | Combine all three into elegant, production code | Real-world Elixir patterns |

---

## 📚 The Lessons

### ✅ **Lesson 1: Basics** (Prerequisites)
**Duration:** 1 hour | **Status:** Complete
- Data types, immutability, pattern matching fundamentals
- The mental model: Elixir as a pipeline

**Files:**
- `lessons/01_basics/notes.md` — Concepts explained
- `lessons/01_basics/examples.exs` — Working code
- `lessons/01_basics/exercises.exs` — 7 practice problems
- `lessons/01_basics/solutions.exs` — Annotated solutions

---

### 📖 **Lesson 2: Functions & Pattern Matching** (DEEP DIVE)
**Duration:** 2-3 hours | **Topics:** 11
- Named functions and function heads
- Pattern matching in function heads (replacing if/else!)
- Guards (`when` clauses)
- Anonymous functions, closures, higher-order functions
- The `&` shorthand and default arguments

**Files:**
- `lessons/02_functions/notes.md` — Master guide
- `lessons/02_functions/examples.exs` — 11 examples
- `lessons/02_functions/exercises.exs` — 10 exercises
- `lessons/02_functions/solutions.exs` — Solutions with insights

---

### 📖 **Lesson 3: Collections — Lists & Tuples**
**Duration:** 2 hours | **Topics:** Lists, tuples, Enum, comprehensions
- Lists as linked lists: why `[head | tail]` matters
- Tuples: fixed-size, when to use each
- `Enum` module: map, filter, reduce
- List comprehensions for elegant transformations

**Files:**
- `lessons/03_collections/notes.md` — Data structures explained
- `lessons/03_collections/examples.exs` — 12 examples
- `lessons/03_collections/exercises.exs` — 10 exercises
- `lessons/03_collections/solutions.exs` — Solutions with insights

---

### 📖 **Lesson 4: Recursion**
**Duration:** 2-3 hours | **Topics:** Base cases, accumulators, patterns
- Base case + recursive case pattern
- Classic patterns: sum, map, filter, find, all?
- Accumulator pattern for efficiency
- Recursion vs Enum (when to use each)

**Files:**
- `lessons/04_recursion/notes.md` — Recursive thinking
- `lessons/04_recursion/examples.exs` — 10 examples + quicksort
- `lessons/04_recursion/exercises.exs` — 10 exercises
- `lessons/04_recursion/solutions.exs` — Solutions with insights

---

### 📖 **Lesson 5: Advanced Pattern Matching**
**Duration:** 2 hours | **Topics:** Combining everything
- Nested pattern matching to arbitrary depth
- Multiple clauses with guards and recursion
- Pattern matching in comprehensions
- Real-world: API response handlers, data validation
- Common pitfalls and solutions

**Files:**
- `lessons/05_advanced_patterns/notes.md` — Real-world patterns
- `lessons/05_advanced_patterns/examples.exs` — 10 complex examples

---

## 🚀 Getting Started

### Option 1: Linear Study Path
Work through lessons 1-5 in order, ~20-25 hours total:

```
Lesson 1 (1h) → Lesson 2 (2-3h) → Lesson 3 (2h) → Lesson 4 (2-3h) → Lesson 5 (2h)
```

### Option 2: By Topic
Jump to the lesson that interests you:

- **Want to understand functions?** → Start with Lesson 2
- **Curious about recursion?** → Start with Lesson 4
- **Need to process data?** → Start with Lesson 3
- **Want real-world patterns?** → Start with Lesson 5

### For Each Lesson

1. **Read notes** (15-20 min) — Understand concepts
2. **Run examples** (15-20 min) — See it work: `elixir lessons/0X_topic/examples.exs`
3. **Do exercises** (45-60 min) — **Try before peeking at solutions!**
4. **Check solutions** (15-20 min) — Read KEY INSIGHTS for deeper understanding
5. **Experiment** (15-30 min) — Modify code, break it, learn

---

## 📖 Full Curriculum Guide

For a detailed breakdown of what you'll learn, study plan, success criteria, and resources:

👉 **See `CURRICULUM.md` for the complete guide**

---

## ⚡ Quick Reference

### By Concept

**Pattern Matching**
- Lesson 1: Basics with `=`, tuples, lists
- Lesson 2: In function heads (replacing if/else!)
- Lesson 5: Nested, with guards, real-world patterns

**Lists & Tuples**
- Lesson 1: Introduction to data types
- Lesson 3: Deep dive, `[head | tail]`, Enum operations
- Lesson 4: Processing with recursion

**Functions**
- Lesson 2: Named, anonymous, closures, higher-order
- Lesson 4: Recursive functions
- Lesson 5: Multiple clauses, guards, real-world logic

**Recursion**
- Lesson 4: Base cases, accumulators, classic patterns
- Lesson 5: Combined with pattern matching and guards

---

## How to Use This Repo
- Each lesson has its own folder under `lessons/`
- Each lesson contains:
  - `notes.md` — Key concepts explained
  - `examples.exs` — Runnable code examples
  - `exercises.exs` — Practice problems (try before peeking at solutions!)
  - `solutions.exs` — Solutions with explanations

## Running Code
```bash
# Run a script
elixir filename.exs

# Start interactive shell
iex

# Run a script in interactive mode
iex filename.exs
```
