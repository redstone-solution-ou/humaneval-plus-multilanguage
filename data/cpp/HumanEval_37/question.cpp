#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <vector>

/// Returns a vector l' such that l' is identical to l at the odd indices, while
/// its values at the even indices are equal to the values at the even indices
/// of l, but sorted in ascending order. Indices are zero-based.
///
/// Examples:
///   sort_even({1, 2, 3})    returns {1, 2, 3}
///   sort_even({5, 6, 3, 4}) returns {3, 6, 5, 4}
std::vector<double> sort_even(const std::vector<double>& l) {
    throw std::logic_error("not implemented");
}
