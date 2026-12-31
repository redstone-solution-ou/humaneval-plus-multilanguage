#include <cstdint>
#include <stdexcept>

// Number of ways to choose 3 items out of m.
static std::int64_t choose3(std::int64_t m) {
    if (m < 3) {
        return 0;
    }
    return m * (m - 1) / 2 * (m - 2) / 3;
}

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
    // a[i] % 3 is 0 when i % 3 == 2, and 1 otherwise. A sum of three such
    // residues is a multiple of 3 only when all three residues are equal.
    const std::int64_t zeros = (n + 1) / 3;
    const std::int64_t ones = n - zeros;
    return choose3(zeros) + choose3(ones);
}
