# Elixir Mastery: Core Curriculum

## What You'll Learn

This focused curriculum teaches the **four pillars of Elixir** — everything you need to become proficient:

1. **Functions & Pattern Matching** — The Elixir way to write logic
2. **Lists & Tuples** — Understanding data structures
3. **Recursion** — Replacing loops with recursive thinking
4. **Advanced Pattern Matching** — Writing elegant, maintainable code

---

## Philosophy

### What's NOT Covered (Yet)

- Modules (we focus on functions first)
- Structs
- Protocols
- Processes & Concurrency (the heart of Elixir, but not foundational)
- OTP & Supervisors
- Phoenix & Web Development
- Ecto & Databases
- Macros & Metaprogramming

These are all built ON TOP of the four pillars. Master these, and the rest flows naturally.

### Why This Focus?

The four pillars are **sufficient to solve real problems**:
- Process CSV/JSON data ✅
- Build data transformation pipelines ✅
- Implement algorithms ✅
- Parse and validate input ✅
- Write concurrent code (later, with processes) ✅

But more importantly: they're the **foundation for everything else**. A shaky foundation leads to struggles later.

---

## The Curriculum

### Lesson 1: Basics (Prerequisite — Already Completed)
- **Duration:** 1 hour
- **Goal:** Understand Elixir's data types, immutability, and pattern matching basics
- **Key Files:**
  - `lessons/01_basics/notes.md` — Core concepts
  - `lessons/01_basics/examples.exs` — Working examples
  - `lessons/01_basics/exercises.exs` — 7 practice problems
  - `lessons/01_basics/solutions.exs` — Annotated solutions

**What you'll know:**
- Data types: atoms, strings, lists, tuples, maps
- Pattern matching as "match operator", not assignment
- Immutability and why it matters
- The mental model: Elixir is a pipeline

---

### Lesson 2: Functions & Pattern Matching (DEEP DIVE)
- **Duration:** 2-3 hours
- **Goal:** Write functions that control flow through pattern matching
- **Key Files:**
  - `lessons/02_functions/notes.md` — The real power of functions
  - `lessons/02_functions/examples.exs` — 11 working examples
  - `lessons/02_functions/exercises.exs` — 10 exercises
  - `lessons/02_functions/solutions.exs` — Detailed solutions

**Topics:**
- Named functions and function heads
- Pattern matching in function heads (replacing if/else)
- Guards (`when` clauses)
- Multiple clauses with different arities
- Anonymous functions and closures
- The `&` shorthand
- Default arguments
- The `with` expression
- Higher-order functions

**What you'll know:**
- How to write 95% fewer conditionals using pattern matching
- How to compose small functions into larger ones
- How to use functions as values
- Why this changes how you think about code

---

### Lesson 3: Collections — Lists & Tuples
- **Duration:** 2 hours
- **Goal:** Understand linked lists, tuples, and when to use each
- **Key Files:**
  - `lessons/03_collections/notes.md` — Data structure deep dive
  - `lessons/03_collections/examples.exs` — 12 working examples
  - `lessons/03_collections/exercises.exs` — 10 exercises
  - `lessons/03_collections/solutions.exs` — Annotated solutions

**Topics:**
- Lists as linked lists (implications for performance)
- Tuples as fixed-size collections
- Head | tail pattern: `[head | tail]`
- `Enum` module: map, filter, reduce, etc.
- List comprehensions
- When to use lists vs tuples
- Performance characteristics

**What you'll know:**
- Why `[head | tail]` is fundamental to Elixir
- How to process lists efficiently
- When to reach for different tools: Enum vs recursion vs comprehensions
- Why prepending is better than appending

---

### Lesson 4: Recursion
- **Duration:** 2-3 hours
- **Goal:** Master recursive thinking and replace loops
- **Key Files:**
  - `lessons/04_recursion/notes.md` — The recursive mindset
  - `lessons/04_recursion/examples.exs` — 10 examples + quicksort
  - `lessons/04_recursion/exercises.exs` — 10 exercises
  - `lessons/04_recursion/solutions.exs` — Detailed solutions

**Topics:**
- Base case and recursive case
- Classic patterns: sum, map, filter, find, all?
- Accumulator pattern
- Tail recursion (optional optimization)
- Recursion vs Enum (when to use each)
- Recursion with multiple cases and guards

**What you'll know:**
- How to think recursively (divide and conquer)
- When to use accumulators
- How to avoid stack overflows
- That recursion + immutability = no side effects

---

### Lesson 5: Advanced Pattern Matching
- **Duration:** 2 hours
- **Goal:** Combine everything into elegant, production-ready code
- **Key Files:**
  - `lessons/05_advanced_patterns/notes.md` — Real-world patterns
  - `lessons/05_advanced_patterns/examples.exs` — 10 complex examples

**Topics:**
- Nested pattern matching to arbitrary depth
- Combining pattern matching with guards
- Recursion + pattern matching + guards
- Different arities as different implementations
- Pattern matching in comprehensions
- The pin operator `^`
- Real-world example: API response handling
- Common pitfalls and solutions

**What you'll know:**
- How to write code that's both elegant AND maintainable
- How to leverage pattern matching for validation + extraction
- How to structure complex functions with multiple clauses
- Real-world patterns from production Elixir code

---

## Study Plan

### Week 1: Foundations
- **Day 1:** Lesson 1 (Basics) — should already be done
- **Day 2:** Lesson 2 Part 1 (Named functions, pattern matching)
- **Day 3:** Lesson 2 Part 2 (Anonymous functions, higher-order)
- **Day 4:** Lesson 2 Part 3 (Guards, with expression)

### Week 2: Collections & Recursion
- **Day 5:** Lesson 3 Part 1 (Lists, [head|tail], Enum)
- **Day 6:** Lesson 3 Part 2 (Tuples, comprehensions, operations)
- **Day 7:** Lesson 4 Part 1 (Basic recursion, sum, map, filter)
- **Day 8:** Lesson 4 Part 2 (Accumulators, tail recursion)

### Week 3: Mastery & Integration
- **Day 9:** Lesson 5 (Advanced patterns, real-world code)
- **Day 10:** Capstone project (combine all four pillars)

**Total time:** ~20-25 hours of focused study

---

## How to Use This Curriculum

### For Each Lesson

1. **Read the notes** (15-20 min)
   - Understand the concepts
   - Read the mental models
   - Look at the diagrams

2. **Run the examples** (15-20 min)
   - `elixir lessons/0X_topic/examples.exs`
   - Look at the output
   - Modify examples and see what changes
   - Play in `iex` — load the examples and experiment

3. **Do the exercises** (45-60 min)
   - Try WITHOUT peeking at solutions
   - Struggle is where learning happens
   - If stuck, re-read the notes, don't jump to solutions
   - This is not cheating — it's how your brain learns

4. **Check solutions** (15-20 min)
   - Compare your approach to the solution
   - Read the **KEY INSIGHTS** after each solution
   - These insights are the real learning

5. **Modify and experiment** (15-30 min)
   - Take the solutions and modify them
   - Break them, then fix them
   - Write your own variations

---

## Capstone Project (Lesson 6)

After completing all five lessons, you'll tackle a capstone project that combines all four pillars:

**Project Ideas:**
1. **CSV Parser** — Read, parse, validate, transform CSV data
2. **JSON Query Tool** — Parse JSON, extract nested values, filter
3. **Data Transformer** — Build a pipeline for complex data transformations
4. **Recursive Tree Processor** — Traverse and transform tree structures
5. **Game Logic Engine** — Model game state with pattern matching + recursion

More details in `lessons/06_capstone/README.md` (coming soon).

---

## Resources

### Official Elixir Resources
- [Elixir Official Guide](https://elixir-lang.org/getting-started/introduction.html)
- [Elixir API Docs](https://hexdocs.pm/elixir)
- [Pattern Matching Guide](https://elixir-lang.org/getting-started/pattern-matching.html)

### Recommended Reading
- "Elixir in Action" by Saša Jurić (great for this level)
- Blog posts on functional programming fundamentals

### Tools
- `iex` — Interactive Elixir shell (essential for experimentation!)
- `elixir filename.exs` — Run a script
- Editor extensions for syntax highlighting

---

## Success Criteria

After completing this curriculum, you should be able to:

✅ **Functions & Pattern Matching**
- [ ] Write functions that control flow through pattern matching (no if/else)
- [ ] Use guards to add validation logic
- [ ] Compose functions with different arities and clauses
- [ ] Write higher-order functions (functions that take/return functions)

✅ **Lists & Tuples**
- [ ] Understand why lists are linked lists and the implications
- [ ] Use `[head | tail]` pattern naturally
- [ ] Process lists with Enum and pattern matching
- [ ] Know when to use lists vs tuples

✅ **Recursion**
- [ ] Think recursively (base case + recursive case)
- [ ] Implement classic patterns (sum, map, filter, find)
- [ ] Use accumulators for efficiency
- [ ] Combine recursion with pattern matching for elegant code

✅ **Advanced Pattern Matching**
- [ ] Destructure nested structures in one operation
- [ ] Use pattern matching for validation AND extraction
- [ ] Combine multiple clauses, guards, and recursion
- [ ] Write code that reads like a specification

✅ **Mindset Shift**
- [ ] Think in terms of immutability, not mutation
- [ ] View functions as data transformations, not procedures
- [ ] Embrace pattern matching instead of conditionals
- [ ] Appreciate the elegance of functional programming

---

## Next Steps (After Mastering These Four Pillars)

Once you're comfortable with these concepts, you can move forward:

1. **Modules** — Organize functions into logical groups
2. **Structs** — Define structured data types
3. **Error Handling** — Patterns for handling failures
4. **Processes** — The heart of Elixir's concurrency
5. **OTP & Supervisors** — Building robust, fault-tolerant systems
6. **Phoenix & Web** — Building web applications
7. **Ecto & Databases** — Persisting data

Each of these builds naturally on the foundations you're building right now.

---

## Getting Help

### Stuck?

1. **Re-read the notes** — Often the answer is there
2. **Experiment in iex** — Interactive exploration is powerful
3. **Look at the examples** — There's usually an example of what you need
4. **Think about the pattern** — What is the structure trying to do?
5. **Ask for help** — The Elixir community is incredibly helpful

### Common Stuck Points

**"I don't understand pattern matching"**
→ Go back to Lesson 1, do the exercises, then try Lesson 2 exercises again

**"My recursion has infinite loops"**
→ Make sure you have a base case that terminates the recursion

**"Pattern matching doesn't work on my data"**
→ Check the structure carefully. Use `inspect()` to see what you're actually getting

**"I prefer if/else, this is confusing"**
→ That's normal! Your brain is rewiring. Write both, compare the solutions

---

## Final Thought

This curriculum is **not about syntax**. Syntax you can learn in an hour.

This is about **rewiring your brain** to think functionally. To see data as immutable pipelines. To use pattern matching as your primary tool for logic.

That takes time. The key is:
- Understand the concepts
- Do the exercises
- Experiment in iex
- Build things

The concepts will click gradually, then suddenly everything makes sense.

**You've got this. 🚀**
