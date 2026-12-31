#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given two positive integers a and b, returns the even digits between a
/// and b (inclusive), in ascending order.
///
/// The bounds may be given in either order.
///
/// Examples:
///   generate_integers(2, 8)   returns {2, 4, 6, 8}
///   generate_integers(8, 2)   returns {2, 4, 6, 8}
///   generate_integers(10, 14) returns {}
std::vector<std::int64_t> generate_integers(std::int64_t a, std::int64_t b) {
    const auto [low, high] = std::minmax({a, b});
    std::vector<std::int64_t> result;
    for (std::int64_t digit = 2; digit <= 8; digit += 2) {
        if (low <= digit && digit <= high) {
            result.push_back(digit);
        }
    }
    return result;
}
