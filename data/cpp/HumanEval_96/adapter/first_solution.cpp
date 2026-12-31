#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns all the prime numbers that are strictly less than `n`, in
/// increasing order.
///
/// `n` is a non-negative integer. The result is empty when there is no prime
/// number less than `n`.
///
/// Examples:
///   count_up_to(5)  returns {2, 3}
///   count_up_to(11) returns {2, 3, 5, 7}
///   count_up_to(0)  returns {}
///   count_up_to(20) returns {2, 3, 5, 7, 11, 13, 17, 19}
///   count_up_to(1)  returns {}
///   count_up_to(18) returns {2, 3, 5, 7, 11, 13, 17}
std::vector<std::int64_t> count_up_to(std::int64_t n) {
    std::vector<std::int64_t> primes;
    if (n <= 2) {
        return primes;
    }
    std::vector<bool> composite(static_cast<std::size_t>(n), false);
    for (std::int64_t i = 2; i < n; ++i) {
        if (composite[static_cast<std::size_t>(i)]) {
            continue;
        }
        primes.push_back(i);
        if (i <= (n - 1) / i) {
            for (std::int64_t j = i * i; j < n; j += i) {
                composite[static_cast<std::size_t>(j)] = true;
            }
        }
    }
    return primes;
}
