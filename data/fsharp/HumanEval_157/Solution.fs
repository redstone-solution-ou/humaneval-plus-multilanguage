module Solution

/// Given the lengths of the three sides of a triangle, returns true if the
/// three sides form a right-angled triangle, and false otherwise.
/// A right-angled triangle is a triangle in which one angle is a right angle,
/// that is, 90 degrees.
/// Any of the three sides can be the hypotenuse. The comparison is exact,
/// with no tolerance.
///
/// Examples:
///     rightAngleTriangle 3.0 4.0 5.0 = true
///     rightAngleTriangle 1.0 2.0 3.0 = false
let rightAngleTriangle (a: float) (b: float) (c: float) : bool =
    let a2 = a * a
    let b2 = b * b
    let c2 = c * c
    a2 = b2 + c2 || b2 = a2 + c2 || c2 = a2 + b2
