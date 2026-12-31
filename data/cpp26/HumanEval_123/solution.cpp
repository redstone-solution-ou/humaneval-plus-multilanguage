#include <algorithm>
#include <bit>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a positive integer `n`, returns a sorted vector with the odd numbers
/// of its Collatz sequence.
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
///   3. The odd numbers of the sequence fit in std::int64_t, but its even
///      numbers may exceed that range.
///
/// Example:
///   get_odd_collatz(5) returns {1, 5}
///   // The Collatz sequence for 5 is {5, 16, 8, 4, 2, 1}, so the odd numbers
///   // are only 1 and 5.
std::vector<std::int64_t> get_odd_collatz(std::int64_t n) {
    if (n <= 0) {
        throw std::invalid_argument("n must be positive");
    }
    std::vector<std::int64_t> odds;
    auto term = static_cast<std::uint64_t>(n);
    term >>= std::countr_zero(term);
    while (term != 1) {
        odds.push_back(static_cast<std::int64_t>(term));
        // For an odd term, (3 * term + 1) / 2 == term + term / 2 + 1, which
        // stays in the range of std::uint64_t.
        term += term / 2 + 1;
        term >>= std::countr_zero(term);
    }
    odds.push_back(1);
    std::ranges::sort(odds);
    return odds;
}
