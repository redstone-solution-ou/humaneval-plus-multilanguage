import Foundation

/// Returns the sum and the product of all the integers in an array.
///
/// The sum of an empty array is 0, and its product is 1.
///
/// The final sum and the final product always fit in an `Int`, but an
/// intermediate product may not (for example, when a later factor is 0).
///
/// - Parameter numbers: The integers to add and to multiply.
/// - Returns: A tuple that consists of the sum and the product of `numbers`.
///
/// Examples:
/// ```swift
/// sumProduct([])            // (sum: 0, product: 1)
/// sumProduct([1, 2, 3, 4])  // (sum: 10, product: 24)
/// ```
func sumProduct(_ numbers: [Int]) -> (sum: Int, product: Int) {
    var sum = 0
    var product = 1
    for number in numbers {
        // Wrapping arithmetic is exact modulo 2^64, so the final values are
        // correct whenever they fit in an Int, even if a partial one does not.
        sum = sum &+ number
        product = product &* number
    }
    return (sum: sum, product: product)
}
