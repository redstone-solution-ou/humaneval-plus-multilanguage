#include <stdexcept>
#include <utility>
#include <vector>

/// From a supplied vector of numbers (of size at least two) select and return
/// the two that are the closest to each other, in order (smaller number,
/// larger number).
///
/// Examples:
///   find_closest_elements({1.0, 2.0, 3.0, 4.0, 5.0, 2.2})  // returns {2.0, 2.2}
///   find_closest_elements({1.0, 2.0, 3.0, 4.0, 5.0, 2.0})  // returns {2.0, 2.0}
std::pair<double, double> find_closest_elements(const std::vector<double>& numbers) {
    throw std::logic_error("not implemented");
}
