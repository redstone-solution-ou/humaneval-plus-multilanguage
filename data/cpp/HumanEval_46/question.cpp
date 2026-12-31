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
/// Write a function to efficiently compute the n-th element of the Fib4
/// number sequence. Do not use recursion.
///
/// n is non-negative, and the result fits in a signed 64-bit integer.
///
/// Examples:
///   fib4(5) returns 4
///   fib4(6) returns 8
///   fib4(7) returns 14
std::int64_t fib4(std::int64_t n) {
    throw std::logic_error("not implemented");
}
