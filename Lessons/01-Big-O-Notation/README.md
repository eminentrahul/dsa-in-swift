# 01 · Big-O Notation

## The one-sentence idea

Big-O describes **how the work grows as the input grows** — not how fast
your machine is, but how the algorithm scales.

If doubling the input doubles the work, that is `O(n)`. If doubling the
input quadruples the work, that is `O(n²)` — and that difference is what
turns a snappy screen into a frozen one at scale.

## The growth rates you will actually meet

| Big-O | Name | Example | n = 10 | n = 1,000 |
|-------|------|---------|--------|-----------|
| `O(1)` | Constant | Array index access, dictionary lookup | 1 | 1 |
| `O(log n)` | Logarithmic | Binary search | ~3 | ~10 |
| `O(n)` | Linear | Scanning a list once | 10 | 1,000 |
| `O(n log n)` | Linearithmic | Good sorting algorithms | ~33 | ~10,000 |
| `O(n²)` | Quadratic | Comparing every pair | 100 | 1,000,000 |
| `O(2ⁿ)` | Exponential | Naive recursive Fibonacci | 1,024 | astronomically huge |

## Rules that simplify everything

1. **Drop constants** — `O(2n)` is `O(n)`. Big-O is about growth shape.
2. **Drop smaller terms** — `O(n² + n)` is `O(n²)`. The biggest term wins.
3. **Different inputs, different variables** — scanning two lists of sizes
   `a` and `b` is `O(a + b)`, not `O(n)`.
4. **Space counts too** — always state extra memory, not just time.

## Worked examples

See [`Examples.swift`](Examples.swift) for runnable versions of:

- `O(1)` — first element of an array
- `O(n)` — linear search
- `O(log n)` — binary search on a sorted array
- `O(n²)` — printing every pair

## Interview traps

- Saying `O(n)` for nested loops over the same array — that is `O(n²)`.
- Forgetting that `array.contains` inside a loop makes the loop `O(n²)`;
  a `Set` lookup brings it back to `O(n)`.
- Quoting average case when the question asks for worst case.
- Ignoring the cost of sorting (`O(n log n)`) when you sort first.

## Practice

1. What is the complexity of finding duplicates with a nested loop? With a `Set`?
2. A function loops over `n` items and, inside, binary-searches a sorted
   array of `n` items. Complexity?
3. Why is `O(n log n)` sorting + one scan often better than `O(n²)` pairs?
