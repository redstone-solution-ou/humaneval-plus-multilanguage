/// Finds the largest negative integer and the smallest positive integer in an array.
///
/// Zero is neither negative nor positive. If the array has no negative integers,
/// `largestNegative` is `nil`; if it has no positive integers, `smallestPositive` is `nil`.
///
/// Examples:
/// ```swift
/// largestSmallestIntegers([2, 4, 1, 3, 5, 7]) // (largestNegative: nil, smallestPositive: 1)
/// largestSmallestIntegers([])                 // (largestNegative: nil, smallestPositive: nil)
/// largestSmallestIntegers([0])                // (largestNegative: nil, smallestPositive: nil)
/// ```
///
/// - Parameter numbers: The integers to search.
/// - Returns: A tuple of the largest negative integer and the smallest positive integer,
///   each `nil` if there is no such integer.
func largestSmallestIntegers(_ numbers: [Int]) -> (largestNegative: Int?, smallestPositive: Int?) {
    let largestNegative = numbers.filter { $0 < 0 }.max()
    let smallestPositive = numbers.filter { $0 > 0 }.min()
    return (largestNegative, smallestPositive)
}
