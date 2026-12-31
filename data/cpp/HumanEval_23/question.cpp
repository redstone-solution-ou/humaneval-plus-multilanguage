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
    throw std::logic_error("not implemented");
}
