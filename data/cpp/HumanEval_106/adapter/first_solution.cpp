#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns a vector of size n such that the value for position i is the
/// factorial of i if i is even, or the sum of the numbers from 1 to i otherwise.
///
/// Positions i start from 1, so the value for position i is stored at index
/// i - 1 of the vector.
/// The factorial of i is the product of the numbers from 1 to i (1 * 2 * ... * i).
///
/// @param n the size of the result, with 0 <= n <= 21, so that every value of
///          the result fits in std::int64_t.
///
/// Example:
///   f(5) returns {1, 2, 6, 24, 15}
std::vector<std::int64_t> f(std::int64_t n) {
    std::vector<std::int64_t> result;
    std::int64_t factorial = 1;
    for (std::int64_t i = 1; i <= n; ++i) {
        if (i % 2 == 0) {
            // Update only at even positions: 21! does not fit in 64 bits.
            factorial *= (i - 1) * i;
            result.push_back(factorial);
        } else {
            result.push_back(i * (i + 1) / 2);
        }
    }
    return result;
}
