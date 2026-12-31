#include <cstdint>
#include <stdexcept>
#include <vector>

static bool is_prime(std::int64_t n) {
    if (n < 2) return false;
    if (n < 4) return true;
    if (n % 2 == 0) return false;
    for (std::int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) return false;
    }
    return true;
}

/// Finds the largest prime value in a list of integers and returns the sum of
/// its decimal digits.
///
/// The list may contain negative numbers, zero and duplicates. It always
/// contains at least one prime.
///
/// Examples:
///   skjkasdkd({0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3}) returns 10
///   skjkasdkd({1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1}) returns 25
///   skjkasdkd({1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3}) returns 13
///   skjkasdkd({0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6}) returns 11
///   skjkasdkd({0, 81, 12, 3, 1, 21}) returns 3
///   skjkasdkd({0, 8, 1, 2, 1, 7}) returns 7
std::int64_t skjkasdkd(const std::vector<std::int64_t>& lst) {
    std::int64_t largest = 0;
    for (std::int64_t x : lst) {
        if (x > largest && is_prime(x)) largest = x;
    }
    std::int64_t sum = 0;
    for (; largest > 0; largest /= 10) sum += largest % 10;
    return sum;
}
