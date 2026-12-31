import Foundation

/// Returns the integer closest to the number that `value` represents.
///
/// If the number is equidistant from two integers, it is rounded away from zero.
///
/// Examples:
/// ```swift
/// closestInteger(to: "10")   // 10
/// closestInteger(to: "15.3") // 15
/// ```
///
/// - Note: Rounding away from zero means that if the given number is
///   equidistant from two integers, the one to return is the one that is the
///   farthest from zero. For example, `closestInteger(to: "14.5")` returns `15`
///   and `closestInteger(to: "-14.5")` returns `-15`.
///
/// - Parameter value: The text of a number. The result fits in an `Int`.
/// - Returns: The closest integer to the number.
func closestInteger(to value: String) -> Int {
    let text = value.trimmingCharacters(in: .whitespacesAndNewlines)
    var scalars = Array(text.unicodeScalars)

    var negative = false
    if let first = scalars.first, first == "-" || first == "+" {
        negative = first == "-"
        scalars.removeFirst()
    }

    func isDigit(_ scalar: Unicode.Scalar) -> Bool {
        return scalar.value >= 48 && scalar.value <= 57
    }

    let parts = scalars.split(separator: ".", omittingEmptySubsequences: false)
    let plain = !scalars.isEmpty && parts.count <= 2 && parts.allSatisfy { $0.allSatisfy(isDigit) }
        && parts.contains { !$0.isEmpty }
    guard plain else {
        // Another form of a number (an exponent, for example): read it as a Double.
        guard let number = Double(text) else {
            fatalError("not a number: \(value)")
        }
        return Int(number.rounded(.toNearestOrAwayFromZero))
    }

    // Exact decimal arithmetic. The magnitude is kept negative: it holds Int.min.
    var magnitude = 0
    for digit in parts[0] {
        magnitude = magnitude * 10 - Int(digit.value - 48)
    }
    if parts.count == 2, let tenth = parts[1].first, tenth.value - 48 >= 5 {
        magnitude -= 1
    }
    return negative ? magnitude : -magnitude
}
