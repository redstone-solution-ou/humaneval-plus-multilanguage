#include <algorithm>
#include <cstddef>
#include <limits>
#include <span>
#include <stdexcept>
#include <utility>
#include <vector>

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
    if (numbers.size() < 2) {
        throw std::invalid_argument("at least two numbers are required");
    }

    // Scan the pairs in input order, so that the first closest pair wins a tie.
    std::pair<double, double> closest{};
    double best = std::numeric_limits<double>::infinity();
    bool found = false;
    for (std::size_t i = 0; i < numbers.size(); ++i) {
        for (std::size_t j = i + 1; j < numbers.size(); ++j) {
            const double low = std::min(numbers[i], numbers[j]);
            const double high = std::max(numbers[i], numbers[j]);
            const double distance = high - low;
            if (!found || distance < best) {
                found = true;
                best = distance;
                closest = {low, high};
            }
        }
    }
    return closest;
}
