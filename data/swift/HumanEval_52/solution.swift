/// Returns `true` if all numbers in `numbers` are strictly below `threshold`.
///
/// Examples:
/// ```swift
/// belowThreshold([1, 2, 4, 10], 100) // true
/// belowThreshold([1, 20, 4, 10], 5) // false
/// ```
func belowThreshold(_ numbers: [Double], _ threshold: Double) -> Bool {
    return numbers.allSatisfy { $0 < threshold }
}
