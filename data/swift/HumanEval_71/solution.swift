import Foundation

/// Returns the area of the triangle with the given side lengths, rounded to
/// 2 decimal places, if the three sides form a valid triangle.
/// Otherwise, returns `-1`.
///
/// Three sides make a valid triangle when the sum of any two sides is greater
/// than the third side.
///
/// Examples:
///
///     triangleArea(3, 4, 5) == 6.00
///     triangleArea(1, 2, 10) == -1
func triangleArea(_ a: Double, _ b: Double, _ c: Double) -> Double {
    guard a + b > c, a + c > b, b + c > a else {
        return -1
    }
    // Heron's formula.
    let s = (a + b + c) / 2
    let area = max(0, s * (s - a) * (s - b) * (s - c)).squareRoot()
    return roundedToHundredths(area)
}

/// Rounds the exact value of `value` to 2 decimal places, without the error
/// that a multiplication by 100 introduces.
private func roundedToHundredths(_ value: Double) -> Double {
    return Double(String(format: "%.2f", value)) ?? value
}
