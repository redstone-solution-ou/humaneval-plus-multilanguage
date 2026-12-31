#include <cstdint>
#include <stdexcept>

/// The FibFib number sequence is a sequence similar to the Fibonacci sequence
/// that is defined as follows:
///   fibfib(0) == 0
///   fibfib(1) == 0
///   fibfib(2) == 1
///   fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)
///
/// Efficiently computes the n-th element of the fibfib number sequence.
/// The result can exceed 64 bits, so it is returned as a 128-bit integer.
///
/// Examples:
///   fibfib(1) == 0
///   fibfib(5) == 4
///   fibfib(8) == 24
__int128 fibfib(std::int64_t n) {
    throw std::logic_error("not implemented");
}
