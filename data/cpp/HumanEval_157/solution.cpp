#include <stdexcept>

/// Checks whether three side lengths form a right-angled triangle.
///
/// A right-angled triangle is a triangle in which one angle is a right angle
/// (90 degrees). The sides may be given in any order, so the hypotenuse can be
/// any of the three arguments. The check is exact: no tolerance is applied.
///
/// @param a length of the first side
/// @param b length of the second side
/// @param c length of the third side
/// @return true if the three sides form a right-angled triangle, false otherwise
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
