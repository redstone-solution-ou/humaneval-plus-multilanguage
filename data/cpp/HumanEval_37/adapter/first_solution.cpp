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
    std::vector<double> evens;
    evens.reserve((l.size() + 1) / 2);
    for (std::size_t i = 0; i < l.size(); i += 2) {
        evens.push_back(l[i]);
    }
    std::sort(evens.begin(), evens.end());

    std::vector<double> result = l;
    for (std::size_t i = 0; i < evens.size(); ++i) {
        result[2 * i] = evens[i];
    }
    return result;
}
