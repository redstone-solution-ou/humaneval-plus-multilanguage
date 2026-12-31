#include <cstddef>
#include <optional>
#include <stdexcept>
#include <string>
#include <vector>

// Number of Unicode code points of a valid UTF-8 string: counts every byte
// that is not a continuation byte (10xxxxxx).
static std::size_t code_point_count(const std::string& text) {
    std::size_t count = 0;
    for (unsigned char byte : text) {
        if ((byte & 0xC0) != 0x80) {
            ++count;
        }
    }
    return count;
}

/// Returns the longest string of a vector of strings.
///
/// If several strings share the greatest length, returns the first of them.
/// Returns std::nullopt if the vector is empty.
///
/// The strings are valid UTF-8 and may hold non-ASCII text. The length of a
/// string is its number of characters, where a character is a Unicode code
/// point, not a byte or a UTF-16 unit.
///
/// Examples:
///   longest({})                 returns std::nullopt
///   longest({"a", "b", "c"})    returns "a"
///   longest({"a", "bb", "ccc"}) returns "ccc"
std::optional<std::string> longest(const std::vector<std::string>& strings) {
    if (strings.empty()) {
        return std::nullopt;
    }
    std::size_t best = 0;
    std::size_t best_length = code_point_count(strings[0]);
    for (std::size_t i = 1; i < strings.size(); ++i) {
        const std::size_t length = code_point_count(strings[i]);
        if (length > best_length) {
            best = i;
            best_length = length;
        }
    }
    return strings[best];
}
