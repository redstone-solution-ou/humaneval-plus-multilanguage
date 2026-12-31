#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

// True if `c` is a UTF-8 continuation byte (0b10xxxxxx).
static constexpr bool is_continuation_byte(char c) {
    return (static_cast<unsigned char>(c) & 0xC0) == 0x80;
}

/// Returns all non-empty prefixes of `text`, from shortest to longest.
///
/// `text` is valid UTF-8. A character is a Unicode code point, not a byte:
/// each prefix is one code point longer than the previous one, and a multi-byte
/// sequence is never split. The last prefix is the whole of `text`. If `text`
/// is empty, the result is empty.
///
/// Examples:
///   all_prefixes("abc")  // returns {"a", "ab", "abc"}
///   all_prefixes("né")   // returns {"n", "né"}
std::vector<std::string> all_prefixes(std::string_view text) {
    std::vector<std::string> prefixes;
    for (std::size_t end = 1; end <= text.size(); ++end) {
        // A prefix ends where the next code point starts, or at the end.
        if (end == text.size() || !is_continuation_byte(text[end])) {
            prefixes.emplace_back(text.substr(0, end));
        }
    }
    return prefixes;
}
