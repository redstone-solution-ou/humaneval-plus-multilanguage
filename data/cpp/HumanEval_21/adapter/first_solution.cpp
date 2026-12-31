#include <algorithm>
#include <stdexcept>
#include <vector>

/// Given a vector of numbers (of at least two elements), applies a linear
/// transform to it, such that the smallest number becomes 0 and the largest
/// becomes 1. Returns the transformed numbers, in the original order.
///
/// Example:
///   rescale_to_unit({1.0, 2.0, 3.0, 4.0, 5.0})
///   // returns {0.0, 0.25, 0.5, 0.75, 1.0}
std::vector<double> rescale_to_unit(const std::vector<double>& numbers) {
    if (numbers.empty()) {
        return {};
    }
    const auto [min_it, max_it] = std::minmax_element(numbers.begin(), numbers.end());
    const double lo = *min_it;
    const double range = *max_it - lo;
    std::vector<double> result;
    result.reserve(numbers.size());
    for (double x : numbers) {
        result.push_back((x - lo) / range);
    }
    return result;
}
