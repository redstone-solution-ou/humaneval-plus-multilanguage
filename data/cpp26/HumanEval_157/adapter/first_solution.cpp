#include <stdexcept>

/// Given the lengths of the three sides of a triangle, returns true if the
/// three sides form a right-angled triangle, and false otherwise.
///
/// A right-angled triangle is a triangle in which one angle is a right angle,
/// that is, 90 degrees. Any of the three sides can be the hypotenuse. The
/// check is exact: no tolerance is applied to the computed values.
///
/// Examples:
///   right_angle_triangle(3, 4, 5) == true
///   right_angle_triangle(1, 2, 3) == false
bool right_angle_triangle(double a, double b, double c) {
    const double a2 = a * a;
    const double b2 = b * b;
    const double c2 = c * c;
    return a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2;
}
