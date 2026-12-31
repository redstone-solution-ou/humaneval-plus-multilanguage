#include <cstdint>
#include <stdexcept>

/// Returns the n-th Fibonacci number, where fib(0) == 0 and fib(1) == 1.
///
/// Examples:
///   fib(10) == 55
///   fib(1) == 1
///   fib(8) == 21
std::int64_t fib(std::int64_t n) {
    if (n <= 0) {
        return 0;
    }
    std::int64_t previous = 0;
    std::int64_t current = 1;
    for (std::int64_t i = 1; i < n; ++i) {
        const std::int64_t next = previous + current;
        previous = current;
        current = next;
    }
    return current;
}
