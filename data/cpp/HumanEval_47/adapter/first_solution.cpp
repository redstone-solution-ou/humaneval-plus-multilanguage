#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <vector>

/// Returns the median of the elements of the non-empty vector `l`.
///
/// The elements are in no particular order. If the number of elements is even,
/// the median is the mean of the two middle elements in sorted order.
///
/// Examples:
///   median({3, 1, 2, 4, 5}) returns 3.0
///   median({-10, 4, 6, 1000, 10, 20}) returns 8.0
double median(const std::vector<double>& l) {
    if (l.empty()) {
        throw std::invalid_argument("median of an empty vector");
    }
    std::vector<double> sorted(l);
    std::sort(sorted.begin(), sorted.end());
    const std::size_t mid = sorted.size() / 2;
    if (sorted.size() % 2 == 1) {
        return sorted[mid];
    }
    return (sorted[mid - 1] + sorted[mid]) / 2.0;
}
