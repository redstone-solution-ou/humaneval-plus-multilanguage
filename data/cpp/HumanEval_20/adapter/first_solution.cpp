#include <algorithm>
#include <cmath>
#include <cstddef>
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
    if (numbers.size() < 2) {
        throw std::invalid_argument("numbers must have at least two elements");
    }
    std::size_t best_i = 0;
    std::size_t best_j = 1;
    double best_distance = std::abs(numbers[0] - numbers[1]);
    for (std::size_t i = 0; i < numbers.size(); ++i) {
        for (std::size_t j = i + 1; j < numbers.size(); ++j) {
            const double distance = std::abs(numbers[i] - numbers[j]);
            if (distance < best_distance) {
                best_distance = distance;
                best_i = i;
                best_j = j;
            }
        }
    }
    return {std::min(numbers[best_i], numbers[best_j]),
            std::max(numbers[best_i], numbers[best_j])};
}
