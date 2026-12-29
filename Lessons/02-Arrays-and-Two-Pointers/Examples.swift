// Arrays & Two Pointers — runnable examples
// Run: swift Lessons/02-Arrays-and-Two-Pointers/Examples.swift

// Two pointers: reverse in place. O(n) time, O(1) extra space.
func reversedInPlace(_ numbers: [Int]) -> [Int] {
    var result = numbers
    var left = 0
    var right = result.count - 1
    while left < right {
        result.swapAt(left, right)
        left += 1
        right -= 1
    }
    return result
}

// Two pointers on a sorted array: is there a pair summing to target?
// O(n) time, O(1) extra space — no nested loop needed.
func hasPairSummingTo(_ target: Int, in sorted: [Int]) -> Bool {
    var left = 0
    var right = sorted.count - 1
    while left < right {
        let sum = sorted[left] + sorted[right]
        if sum == target { return true }
        if sum < target { left += 1 } else { right -= 1 }
    }
    return false
}

// Prefix sums: O(n) setup, then O(1) range-sum queries.
// prefix[i] = sum of the first i elements, so prefix has a leading 0.
struct PrefixSums {
    private let prefix: [Int]

    init(_ numbers: [Int]) {
        var running = [0]
        for value in numbers {
            running.append(running.last! + value)
        }
        prefix = running
    }

    /// Sum of elements in the closed range, e.g. sum(1...3).
    func sum(_ range: ClosedRange<Int>) -> Int {
        prefix[range.upperBound + 1] - prefix[range.lowerBound]
    }
}

// MARK: - Checks
assert(reversedInPlace([1, 2, 3, 4, 5]) == [5, 4, 3, 2, 1])
assert(reversedInPlace([]) == [])
assert(hasPairSummingTo(28, in: [2, 5, 8, 12, 16, 23, 38]))
assert(!hasPairSummingTo(100, in: [2, 5, 8, 12, 16, 23, 38]))

let prefix = PrefixSums([3, 1, 4, 1, 5, 9, 2, 6])
assert(prefix.sum(0...7) == 31)
assert(prefix.sum(2...4) == 10) // 4 + 1 + 5
assert(prefix.sum(5...5) == 9)
print("All Arrays & Two Pointers examples passed ✅")
