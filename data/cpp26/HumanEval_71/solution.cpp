#include <cmath>
#include <format>
#include <stdexcept>
#include <string>

// Rounds to 2 decimal places, based on the exact value of the double.
static double round_to_cents(double value) {
    return std::stod(std::format("{:.2f}", value));
}

/// Given the lengths of the three sides of a triangle, returns the area of
/// the triangle rounded to 2 decimal places if the three sides form a valid
/// triangle. Otherwise returns -1.
///
/// Three sides make a valid triangle when the sum of any two sides is greater
/// than the third side.
///
/// Examples:
///   triangle_area(3, 4, 5) == 6.00
///   triangle_area(1, 2, 10) == -1
double triangle_area(double a, double b, double c) {
    if (a + b <= c || a + c <= b || b + c <= a) {
        return -1.0;
    }
    // Heron's formula.
    const double s = (a + b + c) / 2.0;
    const double area = std::sqrt(s * (s - a) * (s - b) * (s - c));
    return round_to_cents(area);
}
