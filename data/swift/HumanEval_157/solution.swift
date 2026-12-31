/// Determines whether three side lengths form a right-angled triangle.
///
/// A right-angled triangle is a triangle in which one angle is a right angle,
/// that is, 90 degrees. The sides can be given in any order, so any of the
/// three can be the hypotenuse. Side lengths are compared exactly, without a
/// tolerance.
///
/// Examples:
/// ```swift
/// rightAngleTriangle(3, 4, 5) // true
/// rightAngleTriangle(1, 2, 3) // false
/// ```
///
/// - Parameters:
///   - a: The length of the first side.
///   - b: The length of the second side.
///   - c: The length of the third side.
/// - Returns: `true` if the three sides form a right-angled triangle,
///   `false` otherwise.
func rightAngleTriangle(_ a: Double, _ b: Double, _ c: Double) -> Bool {
    let aa = a * a
    let bb = b * b
    let cc = c * c
    return aa == bb + cc || bb == aa + cc || cc == aa + bb
}
