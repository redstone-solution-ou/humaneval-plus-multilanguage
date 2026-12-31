#include <algorithm>
#include <iterator>
#include <stdexcept>
#include <vector>

/// Returns only the positive numbers in the list, in their original order.
///
/// Examples:
///   get_positive({-1, 2, -4, 5, 6})
///     returns {2, 5, 6}
///   get_positive({5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10})
///     returns {5, 3, 2, 3, 9, 123, 1}
std::vector<double> get_positive(const std::vector<double>& l) {
    std::vector<double> result;
    std::copy_if(l.begin(), l.end(), std::back_inserter(result),
                 [](double x) { return x > 0; });
    return result;
}
