#include <cstdint>
#include <stdexcept>

/// Returns the number of times the digit 7 appears in the non-negative
/// integers less than `n` which are divisible by 11 or 13.
///
/// Examples:
///   fizz_buzz(50) == 0
///   fizz_buzz(78) == 2
///   fizz_buzz(79) == 3
std::int64_t fizz_buzz(std::int64_t n) {
    std::int64_t count = 0;
    for (std::int64_t i = 0; i < n; ++i) {
        if (i % 11 != 0 && i % 13 != 0) {
            continue;
        }
        for (std::int64_t rest = i; rest > 0; rest /= 10) {
            if (rest % 10 == 7) {
                ++count;
            }
        }
    }
    return count;
}
