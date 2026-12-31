#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a non-empty vector of integers `lst`, returns the sum of the even
/// elements that are at odd (zero-based) indices.
///
/// Examples:
///   add({4, 2, 6, 7}) == 2
std::int64_t add(const std::vector<std::int64_t>& lst) {
    std::int64_t sum = 0;
    for (std::size_t i = 1; i < lst.size(); i += 2) {
        if (lst[i] % 2 == 0) {
            sum += lst[i];
        }
    }
    return sum;
}
