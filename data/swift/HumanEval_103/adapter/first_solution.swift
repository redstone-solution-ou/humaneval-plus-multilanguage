import Foundation

/// The result of `roundedAvg(_:_:)`.
enum RoundedAverage: Equatable {
    /// The rounded average in binary, with the prefix "0b", for example `.binary("0b11")`.
    case binary(String)
    /// A plain integer: `.integer(-1)` when the range is not valid.
    case integer(Int)
}

/// You are given two positive integers `n` and `m`, and your task is to compute the
/// average of the integers from `n` through `m` (including `n` and `m`).
///
/// Round the answer to the nearest integer and convert that to binary, as a string
/// with the prefix "0b". An average that is exactly halfway between two integers
/// rounds to the even one (26.5 rounds to 26, and 7.5 rounds to 8).
///
/// If `n` is greater than `m`, return `.integer(-1)`.
///
/// Examples:
///
///     roundedAvg(1, 5) == .binary("0b11")
///     roundedAvg(7, 5) == .integer(-1)
///     roundedAvg(10, 20) == .binary("0b1111")
///     roundedAvg(20, 33) == .binary("0b11010")
func roundedAvg(_ n: Int, _ m: Int) -> RoundedAverage {
    guard n <= m else { return .integer(-1) }

    // The average of consecutive integers is the midpoint of the two ends.
    let sum = n + m
    var average = sum / 2
    if sum % 2 != 0 && average % 2 != 0 {
        // Exactly halfway: round to the even neighbor.
        average += 1
    }
    return .binary("0b" + String(average, radix: 2))
}
