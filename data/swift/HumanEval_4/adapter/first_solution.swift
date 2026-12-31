import Foundation

/// Returns the Mean Absolute Deviation of the given numbers around their mean.
///
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a center point (the mean in this case):
/// MAD = average | x - x_mean |
///
/// - Parameter numbers: The numbers of the data set.
/// - Returns: The Mean Absolute Deviation of `numbers`.
///
/// Example:
/// ```swift
/// meanAbsoluteDeviation([1.0, 2.0, 3.0, 4.0])  // 1.0
/// ```
func meanAbsoluteDeviation(_ numbers: [Double]) -> Double {
    guard !numbers.isEmpty else { return 0.0 }
    let count = Double(numbers.count)
    let mean = numbers.reduce(0.0, +) / count
    return numbers.reduce(0.0) { $0 + abs($1 - mean) } / count
}
