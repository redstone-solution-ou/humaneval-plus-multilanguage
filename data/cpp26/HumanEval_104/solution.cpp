#include <algorithm>
#include <cstdint>
#include <iterator>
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

/// Given a list of positive integers `x`, returns a sorted vector of all
/// elements that do not have any even digit.
///
/// Note: the returned vector is sorted in increasing order.
///
/// For example:
///   unique_digits({15, 33, 1422, 1})    // returns {1, 15, 33}
///   unique_digits({152, 323, 1422, 10}) // returns {}
std::vector<std::int64_t> unique_digits(const std::vector<std::int64_t>& x) {
    std::vector<std::int64_t> result;
    std::ranges::copy_if(x, std::back_inserter(result), has_only_odd_digits);
    std::ranges::sort(result);
    return result;
}
