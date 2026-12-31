#include <cstdint>
#include <stdexcept>

/// Returns the Brazilian factorial of `n`, which is defined as:
///
///     brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
///
/// where n > 0.
///
/// For example:
///
///     special_factorial(4) == 288
///
/// The function receives an integer and returns the special factorial of this
/// integer. The inputs are such that the result fits in a std::int64_t.
std::int64_t special_factorial(std::int64_t n) {
    std::int64_t factorial = 1;
    std::int64_t result = 1;
    for (std::int64_t i = 2; i <= n; ++i) {
        factorial *= i;
        result *= factorial;
    }
    return result;
}
