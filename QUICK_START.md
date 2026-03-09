# Quick Start Guide

## 🚀 Start Here

Choose your path:

### Path A: Complete Curriculum (Recommended for Beginners)
You want to master Elixir from the ground up.

1. Start with `CURRICULUM.md` for the overview
2. Work through Lessons 1-5 in order
3. **Time:** ~20-25 hours
4. **Outcome:** Complete mastery of the four pillars

### Path B: Focused Topic (For Experienced Programmers)
You know the basics, want to dive deeper into specific topics.

- **"How do I replace if/else?"** → Start with **Lesson 2**
- **"How do I process lists efficiently?"** → Start with **Lesson 3**
- **"How do loops work in Elixir?"** → Start with **Lesson 4**
- **"How do I write production code?"** → Start with **Lesson 5**

---

## 📝 How Each Lesson Works

### 1. Read the Notes (15 min)
Open `lessons/0X_topic/notes.md`
- Get the concepts
- Understand the why, not just the what
- Read the mental models

### 2. Run the Examples (15 min)
```bash
elixir lessons/0X_topic/examples.exs
```

Or load in interactive mode:
```bash
iex
iex(1)> Code.load_file("lessons/0X_topic/examples.exs")
```

### 3. Do the Exercises (45-60 min)
Open `lessons/0X_topic/exercises.exs`
- **IMPORTANT:** Try WITHOUT peeking at solutions
- Struggle is where learning happens
- If stuck: re-read notes, experiment in `iex`, then try again

### 4. Check Solutions (15 min)
Open `lessons/0X_topic/solutions.exs`
- Compare your approach to the solution
- Read the **📌 KEY INSIGHT** after each solution
- These insights are the real learning

### 5. Experiment (15-30 min)
- Modify the solutions
- Write variations
- Break them, fix them, learn

---

## 💡 Using IEx (Interactive Elixir)

The `iex` shell is your best friend:

```bash
# Start interactive mode
iex

# Paste code directly
iex(1)> defmodule Math do
...(1)>   def add(a, b), do: a + b
...(1)> end

# Test it
iex(2)> Math.add(2, 3)
5

# Load a file
iex(3)> Code.load_file("my_file.exs")

# Reload after edits
iex(4)> recompile()
```

---

## 🎯 Recommended Study Schedule

### Option 1: Deep Dive (10 days)
- **Days 1-2:** Lesson 1 (Basics) — should take 1-2 hours
- **Days 3-4:** Lesson 2 (Functions) — split across 2 days
- **Days 5-6:** Lesson 3 (Collections) — split across 2 days
- **Days 7-8:** Lesson 4 (Recursion) — split across 2 days
- **Days 9:** Lesson 5 (Advanced Patterns)
- **Day 10:** Review + capstone project

### Option 2: Leisurely (3-4 weeks)
- Study 1-2 lessons per week
- Gives time to let concepts sink in
- More time for experimentation

### Option 3: Crash Course (3-5 days)
- 4-5 hours per day
- Focus on exercises over extra experiments
- Fast-track to proficiency

---

## ✅ How to Know You're Ready to Move On

### Lesson 1 Mastery Checklist
- [ ] Understand that `=` is a match operator, not assignment
- [ ] Can destructure tuples, lists, and maps
- [ ] Know the difference between atoms, strings, and numbers

### Lesson 2 Mastery Checklist
- [ ] Can write functions with multiple clauses
- [ ] Comfortable using pattern matching in function heads
- [ ] Understand when to use guards vs pattern matching

### Lesson 3 Mastery Checklist
- [ ] Know why lists are linked lists
- [ ] Can use `[head | tail]` pattern naturally
- [ ] Comfortable with `Enum` operations

### Lesson 4 Mastery Checklist
- [ ] Can write recursive functions with base cases
- [ ] Understand accumulator pattern
- [ ] Know when to use `Enum` vs manual recursion

### Lesson 5 Mastery Checklist
- [ ] Can destructure nested structures
- [ ] Can write functions with multiple clauses, guards, recursion combined
- [ ] Can read and understand real-world Elixir code

---

## 🐛 Troubleshooting

### "I'm getting a syntax error"
→ Check that your code matches the Elixir syntax shown in examples

### "My recursion isn't working"
→ Make sure you have a base case (usually `[]` for lists, or a number boundary)

### "Pattern matching isn't matching"
→ Use `inspect()` to see the actual structure of your data:
```elixir
iex(1)> data = {:ok, 42}
iex(2)> inspect(data)
"{:ok, 42}"
```

### "I prefer if/else, this is confusing"
→ That's normal! Your brain is rewiring. Write both versions, compare them

### "This seems too complex"
→ Go back a lesson. Often you're missing a foundational concept

---

## 🔗 Useful Resources

### During Study
- **Official Docs:** https://elixir-lang.org/getting-started
- **API Reference:** https://hexdocs.pm/elixir
- **Interactive Shell:** Use `iex` and experiment!

### Community
- **Elixir Forum:** https://elixirforum.com
- **Slack Community:** Elixir Slack (#general is helpful)

### After You've Learned the Basics
- "Elixir in Action" by Saša Jurić
- "Programming Elixir" by Dave Thomas
- Projects on GitHub (learn by reading others' code)

---

## 🎓 Success Looks Like

After completing this curriculum, you should be able to:

✅ Write functions that control flow through pattern matching (no if/else!)
✅ Process lists efficiently using recursion and pattern matching
✅ Understand the design patterns behind Elixir code
✅ Read and understand production Elixir code
✅ Write clear, elegant, maintainable code

You won't be an expert yet (that takes months), but you'll have the **foundation** to build expertise.

---

## 🚀 Next Steps

After completing the four pillars:

1. **Explore Modules** — Organize your functions
2. **Learn about Processes** — The heart of Elixir's concurrency
3. **Try Phoenix** — Build web applications
4. **Read source code** — See how experts use these patterns
5. **Build projects** — The best way to learn

---

## 💬 Questions?

Each lesson has detailed notes and examples. If you're stuck:

1. **Re-read the notes** — The answer is often there
2. **Look at examples** — There's usually an example of what you need
3. **Experiment in iex** — Play around, break things safely
4. **Think about patterns** — What is the code structure trying to do?

Remember: **Struggling is learning**. Don't skip to solutions immediately.

Happy learning! 🧪
