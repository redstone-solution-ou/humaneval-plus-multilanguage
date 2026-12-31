#include <cstdint>
#include <stdexcept>

// Number of ways to choose 3 elements out of m.
static constexpr std::int64_t choose3(std::int64_t m) {
    return m < 3 ? 0 : m * (m - 1) / 2 * (m - 2) / 3;
}

/// Given a positive integer `n`, consider the integer array `a` of length `n`
/// whose elements, indexed from 1, are `a[i] = i * i - i + 1` (1 <= i <= n).
///
/// Returns the number of triples `(a[i], a[j], a[k])` with `i < j < k` such
/// that `a[i] + a[j] + a[k]` is a multiple of 3.
///
/// Example:
/// @code
///   get_max_triples(5);  // returns 1
///   // a = {1, 3, 7, 13, 21}
///   // The only valid triple is (1, 7, 13).
/// @endcode
std::int64_t get_max_triples(std::int64_t n) {
    // a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise. A sum of three such
    // residues is a multiple of 3 only when all three are equal.
    const std::int64_t zeros = (n + 1) / 3;
    const std::int64_t ones = n - zeros;
    return choose3(zeros) + choose3(ones);
}
