#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <utility>

static bool is_prime(std::int64_t n) {
    if (n < 2) {
        return false;
    }
    if (n < 4) {
        return true;
    }
    if (n % 2 == 0) {
        return false;
    }
    for (std::int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/// You are given two intervals, where each interval is a pair of integers.
/// For example, interval = {start, end} = {1, 2}.
/// The given intervals are closed, which means that the interval {start, end}
/// includes both start and end.
/// For each given interval, it is assumed that its start is less than or equal
/// to its end.
///
/// Your task is to determine whether the length of the intersection of these
/// two intervals is a prime number.
/// For example, the intersection of the intervals {1, 3} and {2, 4} is {2, 3},
/// whose length is 1, which is not a prime number.
///
/// If the length of the intersection is a prime number, return "YES",
/// otherwise return "NO".
/// If the two intervals don't intersect, return "NO".
///
/// Examples:
///   intersection({1, 2}, {2, 3})     returns "NO"
///   intersection({-1, 1}, {0, 4})    returns "NO"
///   intersection({-3, -1}, {-5, 5})  returns "YES"
std::string intersection(std::pair<std::int64_t, std::int64_t> interval1, std::pair<std::int64_t, std::int64_t> interval2) {
    const std::int64_t start = std::max(interval1.first, interval2.first);
    const std::int64_t end = std::min(interval1.second, interval2.second);
    if (start > end) {
        return "NO";
    }
    return is_prime(end - start) ? "YES" : "NO";
}
