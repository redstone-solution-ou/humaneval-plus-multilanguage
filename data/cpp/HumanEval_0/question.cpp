#include <cmath>
#include <cstddef>
#include <stdexcept>
#include <vector>

/// Checks whether any two numbers in the given vector are closer to each other
/// than the given threshold.
///
/// Examples:
///   has_close_elements({1.0, 2.0, 3.0}, 0.5)                 // returns false
///   has_close_elements({1.0, 2.8, 3.0, 4.0, 5.0, 2.0}, 0.3)  // returns true
bool has_close_elements(const std::vector<double>& numbers, double threshold) {
    throw std::logic_error("not implemented");
}
