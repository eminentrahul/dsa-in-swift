// Big-O Notation — runnable examples
// Run: swift Lessons/01-Big-O-Notation/Examples.swift

// O(1) — constant time: same work whatever the array size.
func firstElement(of numbers: [Int]) -> Int? {
    numbers.first
}

// O(n) — linear time: in the worst case we inspect every element.
func linearSearch(_ target: Int, in numbers: [Int]) -> Int? {
    for (index, value) in numbers.enumerated() where value == target {
        return index
    }
    return nil
}

// O(log n) — logarithmic time: each step halves the search space.
// Requires the array to be sorted.
func binarySearch(_ target: Int, in sorted: [Int]) -> Int? {
    var low = 0
    var high = sorted.count - 1
    while low <= high {
        let mid = low + (high - low) / 2
        if sorted[mid] == target { return mid }
        if sorted[mid] < target { low = mid + 1 } else { high = mid - 1 }
    }
    return nil
}

// O(n^2) — quadratic time: every pair is compared.
func countPairsSummingTo(_ target: Int, in numbers: [Int]) -> Int {
    var count = 0
    for i in numbers.indices {
        for j in numbers.indices where j > i {
            if numbers[i] + numbers[j] == target { count += 1 }
        }
    }
    return count
}

// MARK: - Checks
let sample = [2, 5, 8, 12, 16, 23, 38, 56, 72, 91]
assert(firstElement(of: sample) == 2)
assert(linearSearch(23, in: sample) == 5)
assert(linearSearch(100, in: sample) == nil)
assert(binarySearch(23, in: sample) == 5)
assert(binarySearch(100, in: sample) == nil)
assert(countPairsSummingTo(28, in: sample) == 2) // 12+16, 5+23
print("All Big-O examples passed ✅")
