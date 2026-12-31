#include <algorithm>
#include <vector>

/// Returns true if all numbers in the vector `l` are strictly below the threshold `t`.
///
/// Examples:
///   below_threshold({1, 2, 4, 10}, 100)  // returns true
///   below_threshold({1, 20, 4, 10}, 5)   // returns false
bool below_threshold(const std::vector<double>& l, double t) {
    return std::ranges::all_of(l, [t](double x) { return x < t; });
}
