# 03 · Strings & Hashing

## The one-sentence idea

A hash table trades a little memory for near-instant lookups, and that
single trade turns most `O(n²)` string problems — counting, matching,
grouping — into `O(n)`.

## Strings in Swift are not arrays of characters

Swift `String` is a collection of `Character` values, where each
`Character` is an *extended grapheme cluster* — what a human sees as one
character. `"e\u{301}"` (e + combining accent) is one `Character`, and so
is a flag emoji built from two scalars.

That correctness has a cost: there is no `O(1)` integer indexing.
`s[s.index(s.startIndex, offsetBy: 5)]` walks from the start, so indexing
in a loop is quietly `O(n²)`. The standard fix in interview code:

```swift
let chars = Array(s)   // O(n) once, then O(1) access by Int index
```

Convert once, then treat it like the arrays from Lesson 02.

## Hashing: `Dictionary` and `Set`

| Operation | Average | Worst case | Notes |
|-----------|---------|------------|-------|
| `dict[key]` lookup/insert | `O(1)` | `O(n)` | Collisions; rare with good hashing |
| `set.contains(x)` | `O(1)` | `O(n)` | Same hash table underneath |
| Build from `n` elements | `O(n)` | — | One insert per element |
| Iterate all entries | `O(n)` | — | Order is **not** insertion order |

"Average `O(1)`" is the honest answer interviewers want: Swift's hasher
is randomised per process, which also means `Dictionary`/`Set` iteration
order changes between runs. Never depend on it — sort before printing or
comparing in tests.

## Pattern 1 — Frequency map

Count first, then answer questions from the counts. Anagrams, majority
element, first non-repeating character, and "can this ransom note be
built from that magazine" are all the same shape:

```swift
var counts: [Character: Int] = [:]
for ch in s { counts[ch, default: 0] += 1 }
```

`counts[ch, default: 0] += 1` is the idiomatic one-liner — no
force-unwrapping, no `if let` dance.

## Pattern 2 — Group by a canonical key

To group things that are "the same up to rearrangement", map each item
to a canonical key and use it as a dictionary key. For anagrams the key
is the sorted letters: `"eat"`, `"tea"`, and `"ate"` all become `"aet"`.
Sorting each word costs `O(k log k)` for word length `k`; a 26-slot
frequency tuple is the `O(k)` upgrade when only lowercase ASCII is
guaranteed.

## Pattern 3 — Sliding window (the full version)

Lesson 02 previewed this; here it is properly. For "longest substring
without repeating characters", keep a window `[left, right]` that never
contains a duplicate, plus a dictionary of each character's last seen
index. When `right` hits a character already inside the window, jump
`left` just past its previous occurrence instead of restarting:

```swift
if let previous = lastSeen[ch], previous >= left {
    left = previous + 1
}
```

The `previous >= left` guard is the whole trick: a stale occurrence
*before* the window must not pull `left` backwards. Each index enters
and leaves the window at most once, so the scan is `O(n)` even though
two pointers move.

## Worked examples

See [`Examples.swift`](Examples.swift):

- Character frequency map — `O(n)` time, `O(k)` space for `k` distinct
- First non-repeating character — two passes, still `O(n)`
- Group anagrams by sorted-letter key — `O(n · k log k)`
- Longest substring without repeating characters — sliding window, `O(n)`

## Interview traps

- Indexing a `String` by integer offset in a loop — `O(n²)` in disguise.
  Convert to `[Character]` first.
- Assuming `Dictionary`/`Set` iteration order is stable. It is randomised
  per run; sort when order matters.
- Comparing frequency maps for anagrams but forgetting the length check
  first — equal counts already imply it, but the early exit is free.
- Sliding window: moving `left` backwards on a stale last-seen index
  (missing the `previous >= left` guard).
- Treating `Character` count and UTF-16 length as the same thing — they
  differ as soon as emoji or combining marks appear.

## Practice

1. Given two strings, decide if one is a permutation of the other using a
   single frequency map and one pass over each.
2. Find the longest substring with at most `k` distinct characters.
3. Given a list of words, return the most frequent one; break ties by
   first occurrence (this is where iteration order bites — track it
   yourself).
