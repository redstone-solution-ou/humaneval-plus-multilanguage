#include <cstdint>
#include <stdexcept>
#include <utility>

/// Returns the n-th Fibonacci number, with fib(0) == 0 and fib(1) == 1.
///
/// Examples:
///   fib(10) == 55
///   fib(1) == 1
///   fib(8) == 21
std::int64_t fib(std::int64_t n) {
    if (n < 2) {
        return n;
    }
    std::int64_t previous = 0;
    std::int64_t current = 1;
    for (std::int64_t i = 2; i <= n; ++i) {
        previous = std::exchange(current, previous + current);
    }
    return current;
}
