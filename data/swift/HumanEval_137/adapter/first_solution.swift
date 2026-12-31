import Foundation

/// A real number given as an integer, a floating-point value, or a string.
enum RealNumber: Equatable, Sendable {
    case int(Int)
    case double(Double)
    /// The text of a real number. The decimal separator is either `.` or `,`.
    case string(String)
}

/// Returns the `Double` value of a real number.
private func doubleValue(of number: RealNumber) -> Double {
    switch number {
    case .int(let value):
        return Double(value)
    case .double(let value):
        return value
    case .string(let text):
        let normalized = text
            .replacingOccurrences(of: ",", with: ".")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        guard let value = Double(normalized) else {
            preconditionFailure("not a real number: \(text)")
        }
        return value
    }
}

/// Compares two real numbers, each given as an integer, a floating-point value,
/// or a string, and returns the larger one in its original representation
/// (the same enum case with the same payload).
///
/// The numbers are compared by their `Double` values.
///
/// - Note: If a real number is represented as a string, the decimal separator
///   might be `.` or `,`.
///
/// - Parameters:
///   - a: The first number.
///   - b: The second number.
/// - Returns: The larger of the two arguments, unchanged, or `nil` if the values are equal.
///
/// Examples:
/// ```swift
/// compareOne(.int(1), .double(2.5))         // .double(2.5)
/// compareOne(.int(1), .string("2,3"))       // .string("2,3")
/// compareOne(.string("5,1"), .string("6"))  // .string("6")
/// compareOne(.string("1"), .int(1))         // nil
/// ```
func compareOne(_ a: RealNumber, _ b: RealNumber) -> RealNumber? {
    let x = doubleValue(of: a)
    let y = doubleValue(of: b)
    if x == y {
        return nil
    }
    return x > y ? a : b
}
