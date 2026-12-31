import Foundation

/// A number that is either an integer or a floating-point value.
///
/// Integer literals create `.int` values and floating-point literals create
/// `.double` values.
enum Number: Equatable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {
    case int(Int)
    case double(Double)

    init(integerLiteral value: Int) {
        self = .int(value)
    }

    init(floatLiteral value: Double) {
        self = .double(value)
    }
}

/// Returns `true` if one of the three numbers is equal to the sum of the other
/// two, and all the numbers are integers. Returns `false` in any other case.
///
/// Only `.int` values count as integers: a `.double` value is not an integer,
/// even if it has no fractional part (such as `3.0`). The integers can be
/// anywhere in the range of `Int`.
///
/// Examples:
///
///     anyInt(5, 2, 7)        // true
///     anyInt(3, 2, 2)        // false
///     anyInt(3, -2, 1)       // true
///     anyInt(3.6, -2.2, 2)   // false
func anyInt(_ x: Number, _ y: Number, _ z: Number) -> Bool {
    fatalError("not implemented")
}
