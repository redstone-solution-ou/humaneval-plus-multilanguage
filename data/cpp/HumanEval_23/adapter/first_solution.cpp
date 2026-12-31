#include <cstdint>
#include <stdexcept>
#include <string>

/// Returns the length of the given string, in characters.
///
/// `text` is valid UTF-8. A character is a Unicode code point, not a byte
/// or a UTF-16 unit, so the result can be less than `text.size()`.
///
/// Examples:
///   string_length("")     // returns 0
///   string_length("abc")  // returns 3
std::int64_t string_length(const std::string& text) {
    std::int64_t count = 0;
    for (const char ch : text) {
        // Every code point has exactly one byte that is not a continuation
        // byte (10xxxxxx).
        if ((static_cast<unsigned char>(ch) & 0xC0) != 0x80) {
            ++count;
        }
    }
    return count;
}
