#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a positive integer n, returns the odd numbers in its Collatz sequence,
/// sorted in increasing order.
///
/// The Collatz conjecture is a conjecture in mathematics that concerns a
/// sequence defined as follows: start with any positive integer n. Then each
/// term is obtained from the previous term as follows: if the previous term is
/// even, the next term is one half of the previous term. If the previous term
/// is odd, the next term is 3 times the previous term plus 1. The conjecture is
/// that no matter what value of n, the sequence will always reach 1.
///
/// Notes:
///   1. The Collatz sequence of 1 is {1}.
///   2. The returned vector is sorted in increasing order.
///   3. Every odd number in the sequence fits in std::int64_t, but the even
///      terms (3 * x + 1) may exceed its range.
///
/// Example:
///   get_odd_collatz(5) returns {1, 5}
///   // The Collatz sequence for 5 is {5, 16, 8, 4, 2, 1}, so the odd numbers
///   // are only 1 and 5.
std::vector<std::int64_t> get_odd_collatz(std::int64_t n) {
    std::vector<std::int64_t> odds;
    std::uint64_t x = static_cast<std::uint64_t>(n);
    while (x > 1) {
        if (x % 2 == 1) {
            odds.push_back(static_cast<std::int64_t>(x));
            // For odd x, (3 * x + 1) / 2 == x + x / 2 + 1. Taking both steps at
            // once keeps the value within the range of std::uint64_t.
            x += x / 2 + 1;
        } else {
            x /= 2;
        }
    }
    odds.push_back(1);
    std::sort(odds.begin(), odds.end());
    return odds;
}
