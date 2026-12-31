import Foundation

/// Checks whether any two numbers in the given array are closer to each other
/// than the given threshold.
///
/// - Parameters:
///   - numbers: The numbers to compare.
///   - threshold: The distance below which two numbers are considered close.
/// - Returns: `true` if two elements at different positions differ by strictly
///   less than `threshold`; otherwise, `false`.
///
/// Examples:
/// ```swift
/// hasCloseElements([1.0, 2.0, 3.0], threshold: 0.5) // false
/// hasCloseElements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], threshold: 0.3) // true
/// ```
func hasCloseElements(_ numbers: [Double], threshold: Double) -> Bool {
    for i in numbers.indices {
        for j in numbers.indices where j > i {
            if abs(numbers[i] - numbers[j]) < threshold {
                return true
            }
        }
    }
    return false
}
