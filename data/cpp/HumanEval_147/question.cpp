#include <cstdint>
#include <stdexcept>

/// Given a positive integer n, consider the integer array a of length n where,
/// for each i (1 <= i <= n), a[i] = i * i - i + 1 (indices are 1-based).
///
/// Returns the number of triples (a[i], a[j], a[k]) with i < j < k such that
/// a[i] + a[j] + a[k] is a multiple of 3.
///
/// Example:
///     get_max_triples(5) returns 1
///     Explanation:
///     a = {1, 3, 7, 13, 21}
///     The only valid triple is (1, 7, 13).
std::int64_t get_max_triples(std::int64_t n) {
    throw std::logic_error("not implemented");
}
