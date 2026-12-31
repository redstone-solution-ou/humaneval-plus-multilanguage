#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a non-empty vector of integers, returns the sum of all of the odd
/// elements that are in even positions (positions are counted from 0).
///
/// Examples:
///   solution({5, 8, 7, 1}) == 12
///   solution({3, 3, 3, 3, 3}) == 9
///   solution({30, 13, 24, 321}) == 0
std::int64_t solution(const std::vector<std::int64_t>& lst) {
    std::int64_t sum = 0;
    for (std::size_t i = 0; i < lst.size(); i += 2) {
        // The remainder of a negative odd number is -1, so compare with 0.
        if (lst[i] % 2 != 0) {
            sum += lst[i];
        }
    }
    return sum;
}
