#include <array>
#include <cstddef>
#include <cstdint>
#include <stdexcept>

/// The Fib4 number sequence is a sequence similar to the Fibonacci sequence
/// that is defined as follows:
///   fib4(0) -> 0
///   fib4(1) -> 0
///   fib4(2) -> 2
///   fib4(3) -> 0
///   fib4(n) -> fib4(n-1) + fib4(n-2) + fib4(n-3) + fib4(n-4)
///
/// Write a function to efficiently compute the n-th element of the fib4 number
/// sequence. Do not use recursion.
///
/// `n` is non-negative, and the result fits in a `std::int64_t`.
///
/// Examples:
///   fib4(5) == 4
///   fib4(6) == 8
///   fib4(7) == 14
std::int64_t fib4(std::int64_t n) {
    // last[i % 4] holds fib4(i) for the four most recent indices.
    std::array<std::int64_t, 4> last{0, 0, 2, 0};
    for (std::int64_t i = 4; i <= n; ++i) {
        last[static_cast<std::size_t>(i % 4)] = last[0] + last[1] + last[2] + last[3];
    }
    return last[static_cast<std::size_t>(n % 4)];
}
