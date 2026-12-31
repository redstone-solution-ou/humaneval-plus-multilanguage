#include <algorithm>
#include <stdexcept>
#include <vector>

/// Returns the maximum element of the non-empty vector `l`.
///
/// Examples:
///   max_element({1.0, 2.0, 3.0}) == 3.0
///   max_element({5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0}) == 123.0
double max_element(const std::vector<double>& l) {
    if (l.empty()) {
        throw std::invalid_argument("max_element: empty vector");
    }
    return std::ranges::max(l);
}
