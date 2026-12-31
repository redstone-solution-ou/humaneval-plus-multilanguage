#include <algorithm>
#include <stdexcept>
#include <vector>

/// Returns the maximum element of a non-empty vector.
///
/// Examples:
///   max_element({1, 2, 3}) returns 3
///   max_element({5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}) returns 123
double max_element(const std::vector<double>& numbers) {
    if (numbers.empty()) {
        throw std::invalid_argument("max_element: empty vector");
    }
    return *std::max_element(numbers.begin(), numbers.end());
}
