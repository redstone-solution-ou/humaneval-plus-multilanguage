#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

static bool has_only_odd_digits(std::int64_t n) {
    do {
        if (n % 2 == 0) {
            return false;
        }
        n /= 10;
    } while (n != 0);
    return true;
}

/// Given a vector of positive integers `x`, returns a sorted vector of all
/// elements that do not have any even digit.
///
/// Note: the returned vector is sorted in increasing order.
///
/// Examples:
///   unique_digits({15, 33, 1422, 1})    // returns {1, 15, 33}
///   unique_digits({152, 323, 1422, 10}) // returns {}
std::vector<std::int64_t> unique_digits(const std::vector<std::int64_t>& x) {
    std::vector<std::int64_t> result;
    for (std::int64_t n : x) {
        if (has_only_odd_digits(n)) {
            result.push_back(n);
        }
    }
    std::sort(result.begin(), result.end());
    return result;
}
