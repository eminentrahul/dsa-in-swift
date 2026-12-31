// Strings & Hashing — runnable examples
// Run: swift Lessons/03-Strings-and-Hashing/Examples.swift

// Frequency map: count every character in one pass.
// O(n) time, O(k) space for k distinct characters.
func characterFrequency(of s: String) -> [Character: Int] {
    var counts: [Character: Int] = [:]
    for ch in s {
        counts[ch, default: 0] += 1
    }
    return counts
}

// First non-repeating character: count, then scan again in original order.
// Two passes is still O(n) time, O(k) space. Returns nil if every
// character repeats (or the string is empty).
func firstNonRepeatingCharacter(in s: String) -> Character? {
    let counts = characterFrequency(of: s)
    for ch in s where counts[ch] == 1 {
        return ch
    }
    return nil
}

// Group anagrams: the sorted letters are a canonical key, so anagrams
// land in the same bucket. O(n * k log k) time for n words of length k.
// Groups are sorted before returning because Dictionary iteration order
// is randomised per run — never depend on it.
func groupAnagrams(_ words: [String]) -> [[String]] {
    var buckets: [String: [String]] = [:]
    for word in words {
        let key = String(word.sorted())
        buckets[key, default: []].append(word)
    }
    return buckets.values
        .map { $0.sorted() }
        .sorted { $0[0] < $1[0] }
}

// Longest substring without repeating characters: sliding window with a
// last-seen index map. `left` only ever moves forward, so O(n) time and
// O(k) space. The `previous >= left` guard stops a stale occurrence
// before the window from pulling `left` backwards.
func longestUniqueSubstringLength(in s: String) -> Int {
    let chars = Array(s) // O(n) once, then O(1) index access
    var lastSeen: [Character: Int] = [:]
    var left = 0
    var best = 0
    for right in chars.indices {
        let ch = chars[right]
        if let previous = lastSeen[ch], previous >= left {
            left = previous + 1
        }
        lastSeen[ch] = right
        best = max(best, right - left + 1)
    }
    return best
}

// MARK: - Checks
assert(characterFrequency(of: "banana") == ["b": 1, "a": 3, "n": 2])
assert(characterFrequency(of: "").isEmpty)

assert(firstNonRepeatingCharacter(in: "aabbcdd") == "c")
assert(firstNonRepeatingCharacter(in: "aabb") == nil)
assert(firstNonRepeatingCharacter(in: "") == nil)

assert(groupAnagrams(["eat", "tea", "tan", "ate", "nat", "bat"])
    == [["ate", "eat", "tea"], ["bat"], ["nat", "tan"]])
assert(groupAnagrams([]) == [])

assert(longestUniqueSubstringLength(in: "abcabcbb") == 3) // "abc"
assert(longestUniqueSubstringLength(in: "bbbbb") == 1)    // "b"
assert(longestUniqueSubstringLength(in: "pwwkew") == 3)   // "wke"
assert(longestUniqueSubstringLength(in: "abba") == 2)     // stale-index guard
assert(longestUniqueSubstringLength(in: "") == 0)
print("All Strings & Hashing examples passed ✅")
