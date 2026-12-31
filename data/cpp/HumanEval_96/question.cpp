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
    throw std::logic_error("not implemented");
}
