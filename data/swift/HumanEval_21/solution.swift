/// Applies a linear transform to the given list of numbers (of at least two elements),
/// such that the smallest number becomes 0 and the largest becomes 1.
///
/// Examples:
/// ```swift
/// rescaleToUnit([1.0, 2.0, 3.0, 4.0, 5.0]) // [0.0, 0.25, 0.5, 0.75, 1.0]
/// ```
func rescaleToUnit(_ numbers: [Double]) -> [Double] {
    guard let smallest = numbers.min(), let largest = numbers.max() else {
        return []
    }
    let range = largest - smallest
    return numbers.map { ($0 - smallest) / range }
}
