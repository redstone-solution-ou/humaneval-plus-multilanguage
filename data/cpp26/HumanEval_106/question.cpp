#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns a vector of size n such that the element for position i, with i
/// counted from 1, is the factorial of i if i is even, or the sum of the
/// numbers from 1 to i otherwise.
///
/// The factorial of i is the product of the numbers from 1 to i
/// (1 * 2 * ... * i).
///
/// n is non-negative, and every element of the result fits in a std::int64_t.
///
/// Example:
///   f(5) == std::vector<std::int64_t>{1, 2, 6, 24, 15}
std::vector<std::int64_t> f(std::int64_t n) {
    throw std::logic_error("not implemented");
}
