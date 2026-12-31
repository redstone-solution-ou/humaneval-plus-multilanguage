#include <cmath>
#include <stdexcept>

/// Returns the decimal part of a positive floating point number.
///
/// A positive floating point number can be decomposed into an integer part
/// (the largest integer not greater than the number) and decimals (the
/// leftover part, always smaller than 1).
///
/// Example:
///   truncate_number(3.5)  // returns 0.5
double truncate_number(double number) {
    return number - std::floor(number);
}
