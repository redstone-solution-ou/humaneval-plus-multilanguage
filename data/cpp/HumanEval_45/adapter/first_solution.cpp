#include <stdexcept>

/// Returns the area of a triangle, given the length of a side and the
/// height relative to that side.
///
/// Examples:
///   triangle_area(5, 3) returns 7.5
double triangle_area(double a, double h) {
    return a * h / 2.0;
}
