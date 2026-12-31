/// Inserts the number `delimiter` between every two consecutive elements of `numbers`.
///
/// - Parameters:
///   - numbers: The numbers to separate.
///   - delimiter: The number to insert between consecutive elements.
/// - Returns: The elements of `numbers`, in order, with `delimiter` between each pair of neighbors.
///
/// Examples:
///
/// ```swift
/// intersperse([], delimiter: 4) // []
/// intersperse([1, 2, 3], delimiter: 4) // [1, 4, 2, 4, 3]
/// ```
func intersperse(_ numbers: [Int], delimiter: Int) -> [Int] {
    guard let first = numbers.first else { return [] }
    var result = [first]
    result.reserveCapacity(numbers.count * 2 - 1)
    for number in numbers.dropFirst() {
        result.append(delimiter)
        result.append(number)
    }
    return result
}
