#include <cstdint>
#include <stdexcept>
#include <utility>

/// Given an integer, returns a pair that holds the number of its even and odd
/// decimal digits, respectively. The sign is not a digit.
///
/// Examples:
///   even_odd_count(-12) == std::pair{1, 1}
///   even_odd_count(123) == std::pair{1, 2}
std::pair<int, int> even_odd_count(std::int64_t num) {
    throw std::logic_error("not implemented");
}
