/// Returns the greatest integer in `numbers` that is greater than zero and whose
/// frequency is greater than or equal to its own value.
///
/// The frequency of an integer is the number of times it appears in the array.
///
/// - Parameter numbers: A non-empty array of positive integers.
/// - Returns: The greatest integer that satisfies the condition, or `-1` if there
///   is no such integer.
///
/// Examples:
/// ```swift
/// search([4, 1, 2, 2, 3, 1]) == 2
/// search([1, 2, 2, 3, 3, 3, 4, 4, 4]) == 3
/// search([5, 5, 4, 4, 4]) == -1
/// ```
func search(_ numbers: [Int]) -> Int {
    var counts: [Int: Int] = [:]
    for number in numbers {
        counts[number, default: 0] += 1
    }
    var best = -1
    for (value, count) in counts where value > 0 && count >= value {
        best = max(best, value)
    }
    return best
}
