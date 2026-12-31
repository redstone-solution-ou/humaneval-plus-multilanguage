#include <cstdint>
#include <stdexcept>
#include <tuple>

/// Given an integer, returns a tuple that has the number of even and odd
/// decimal digits respectively. The sign of the number is ignored.
///
/// Examples:
///   even_odd_count(-12) returns {1, 1}
///   even_odd_count(123) returns {1, 2}
std::tuple<int, int> even_odd_count(std::int64_t num) {
    throw std::logic_error("not implemented");
}
