#include <algorithm>
#include <optional>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

// Counts the code points of a UTF-8 string: every byte that is not a
// continuation byte (10xxxxxx) starts a code point.
static auto code_point_count(std::string_view text) {
    return std::ranges::count_if(text, [](char c) {
        return (static_cast<unsigned char>(c) & 0xC0) != 0x80;
    });
}

/// Returns the longest string of `strings`. If several strings have the same
/// greatest length, returns the first one of them. Returns `std::nullopt` if
/// `strings` is empty.
///
/// The strings are valid UTF-8. The length of a string is its number of Unicode
/// code points, not its number of bytes.
///
/// Examples:
///   longest({})                  // std::nullopt
///   longest({"a", "b", "c"})     // "a"
///   longest({"a", "bb", "ccc"})  // "ccc"
std::optional<std::string> longest(const std::vector<std::string>& strings) {
    // max_element returns the first of the greatest elements.
    const auto it = std::ranges::max_element(strings, {}, [](const std::string& s) {
        return code_point_count(s);
    });
    if (it == strings.end()) {
        return std::nullopt;
    }
    return *it;
}
