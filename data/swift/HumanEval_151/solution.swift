import Foundation

/// A number that is either an integer or a floating-point value.
enum Number: Equatable, Sendable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {
    case int(Int)
    case double(Double)

    init(integerLiteral value: Int) {
        self = .int(value)
    }

    init(floatLiteral value: Double) {
        self = .double(value)
    }
}

/// Returns the sum of the squares of the odd numbers in `numbers`.
///
/// Numbers that are negative or not integers are ignored. A `.double` value
/// is never an integer, even when it has no fractional part (such as `3.0`).
///
///     doubleTheDifference([1, 3, 2, 0]) // 1 + 9 + 0 + 0 = 10
///     doubleTheDifference([-1, -2, 0])  // 0
///     doubleTheDifference([9, -2])      // 81
///     doubleTheDifference([0])          // 0
///
/// - Parameter numbers: The numbers to process.
/// - Returns: The sum of the squares, or 0 if `numbers` is empty.
func doubleTheDifference(_ numbers: [Number]) -> Int {
    var sum = 0
    for case .int(let value) in numbers where value > 0 && value % 2 != 0 {
        sum += value * value
    }
    return sum
}
