#include <span>
#include <stdexcept>
#include <utility>

/// From a supplied list of numbers (of length at least two), select and return
/// the two that are closest to each other, in order (smaller number, larger
/// number).
///
/// Examples:
///   find_closest_elements(std::vector{1.0, 2.0, 3.0, 4.0, 5.0, 2.2})
///     returns {2.0, 2.2}
///   find_closest_elements(std::vector{1.0, 2.0, 3.0, 4.0, 5.0, 2.0})
///     returns {2.0, 2.0}
std::pair<double, double> find_closest_elements(std::span<const double> numbers) {
    throw std::logic_error("not implemented");
}
