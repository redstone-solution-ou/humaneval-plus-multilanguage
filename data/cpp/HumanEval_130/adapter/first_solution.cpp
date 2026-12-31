#include <cstdint>
#include <stdexcept>
#include <vector>

/// Everyone knows the Fibonacci sequence, it was studied deeply by
/// mathematicians in the last couple of centuries. However, what people don't
/// know is the Tribonacci sequence.
///
/// The Tribonacci sequence is defined by the recurrence (where `/` is the
/// mathematical division):
///
///     tri(1) = 3
///     tri(n) = 1 + n / 2, if n is even.
///     tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
///
/// For example:
///
///     tri(2) = 1 + (2 / 2) = 2
///     tri(4) = 3
///     tri(3) = tri(2) + tri(1) + tri(4)
///            = 2 + 3 + 3 = 8
///
/// You are given a non-negative integer n. Return a vector of the first n + 1
/// numbers of the Tribonacci sequence, that is, the terms from index 0 to
/// index n.
///
/// Examples:
///
///     tri(3) returns {1.0, 3.0, 2.0, 8.0}
std::vector<double> tri(std::int64_t n) {
    std::vector<double> terms;
    terms.reserve(static_cast<std::size_t>(n) + 1);
    for (std::int64_t i = 0; i <= n; ++i) {
        if (i == 1) {
            terms.push_back(3.0);
        } else if (i % 2 == 0) {
            terms.push_back(1.0 + static_cast<double>(i / 2));
        } else {
            // The next term has an even index, so it has a closed form.
            const double next = 1.0 + static_cast<double>((i + 1) / 2);
            const auto k = static_cast<std::size_t>(i);
            terms.push_back(terms[k - 1] + terms[k - 2] + next);
        }
    }
    return terms;
}
