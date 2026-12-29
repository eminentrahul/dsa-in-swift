# 02 · Arrays & Two Pointers

## The one-sentence idea

An array stores elements side by side in memory, so reaching any element
by index is instant — but inserting in the middle means shifting
everything after it.

## Operation costs (Swift `Array`)

| Operation | Cost | Why |
|-----------|------|-----|
| Access by index `a[i]` | `O(1)` | Direct memory offset |
| Append `a.append(x)` | `O(1)` amortised | Capacity doubles when full |
| Insert/remove at end | `O(1)` | Nothing shifts |
| Insert/remove at start/middle | `O(n)` | Later elements shift |
| Search `a.contains(x)` | `O(n)` | Linear scan |
| Sort `a.sorted()` | `O(n log n)` | Timsort-style hybrid |

In Swift, `Array` is a value type with copy-on-write: assigning it to a
new variable is cheap until one copy is mutated.

## Pattern 1 — Two pointers

Two indices moving towards each other (or in the same direction) turn
many `O(n²)` pair problems into `O(n)`.

Classic uses: reverse in place, check palindrome, pair sum in a sorted
array, remove duplicates from a sorted array.

## Pattern 2 — Prefix sums

Precompute running totals once (`O(n)`), then answer any range-sum query
in `O(1)`: `sum(l...r) = prefix[r + 1] - prefix[l]`.

## Pattern 3 — Sliding window (preview)

A window `[left, right]` that only moves forward finds longest/shortest
subarrays in `O(n)` instead of checking every subarray in `O(n²)`.
Covered fully in the Strings & Hashing lesson.

## Worked examples

See [`Examples.swift`](Examples.swift):

- Reverse an array in place with two pointers — `O(n)` time, `O(1)` space
- Pair sum in a sorted array — `O(n)` instead of `O(n²)`
- Range sums with prefix sums — `O(1)` per query after `O(n)` setup

## Interview traps

- Mutating an array while iterating over it.
- Assuming `insert(at: 0)` is cheap — it is `O(n)` every time.
- Using `contains` in a loop (`O(n²)`) where a `Set` gives `O(n)`.
- Off-by-one errors with prefix sums: keep the leading `0`.

## Practice

1. Move all zeroes to the end, preserving order, in `O(n)` and `O(1)` space.
2. Given a sorted array, remove duplicates in place and return the new length.
3. Find the maximum sum of any contiguous subarray (Kadane's algorithm).
