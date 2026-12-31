#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string_view>

/// Returns the length of the given string, in characters.
///
/// `text` is valid UTF-8. A character is a Unicode code point, not a byte
/// or a UTF-16 unit, so a non-ASCII character that takes several bytes
/// counts as one.
///
/// Examples:
///   string_length("")    // returns 0
///   string_length("abc") // returns 3
std::int64_t string_length(std::string_view text) {
    // Each code point has exactly one byte that is not a continuation byte (10xxxxxx).
    return std::ranges::count_if(text, [](char ch) {
        return (static_cast<unsigned char>(ch) & 0xC0) != 0x80;
    });
}
