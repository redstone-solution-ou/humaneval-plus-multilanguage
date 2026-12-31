#include <algorithm>
#include <stdexcept>
#include <vector>

/// Returns true if all the values in `numbers` are strictly below `threshold`.
/// Returns true if `numbers` is empty.
///
/// Examples:
///   below_threshold({1, 2, 4, 10}, 100)  // returns true
///   below_threshold({1, 20, 4, 10}, 5)   // returns false
bool below_threshold(const std::vector<double>& numbers, double threshold) {
    return std::all_of(numbers.begin(), numbers.end(),
                       [threshold](double x) { return x < threshold; });
}
