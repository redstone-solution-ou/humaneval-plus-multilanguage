#include <cstdint>
#include <stdexcept>
#include <string>

/// Returns a string containing the space-delimited numbers from 0 up to n,
/// inclusive.
///
/// Examples:
///   string_sequence(0) returns "0"
///   string_sequence(5) returns "0 1 2 3 4 5"
std::string string_sequence(std::int64_t n) {
    std::string result;
    for (std::int64_t i = 0; i <= n; ++i) {
        if (i > 0) {
            result += ' ';
        }
        result += std::to_string(i);
    }
    return result;
}
