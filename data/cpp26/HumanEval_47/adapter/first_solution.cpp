#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <vector>

/// Returns the median of the elements in the non-empty vector `l`.
///
/// If the number of elements is even, the median is the mean of the two
/// middle elements in sorted order.
///
/// Examples:
///   median({3, 1, 2, 4, 5}) == 3.0
///   median({-10, 4, 6, 1000, 10, 20}) == 8.0
double median(std::vector<double> l) {
    if (l.empty()) {
        throw std::invalid_argument("median of an empty vector");
    }
    std::ranges::sort(l);
    const std::size_t mid = l.size() / 2;
    if (l.size() % 2 == 1) {
        return l[mid];
    }
    return (l[mid - 1] + l[mid]) / 2.0;
}
