#include <cstddef>
#include <stdexcept>
#include <string>

/// Returns a copy of `text` in which the spaces are replaced as follows:
///   - each run of more than 2 consecutive spaces becomes a single '-';
///   - every other space becomes an underscore '_'.
///
/// `text` is a UTF-8 encoded string, and so is the result. A character is a
/// Unicode code point, not a byte. Only the space character ' ' (U+0020) counts
/// as a space; all the other characters, including non-ASCII ones, are kept
/// unchanged.
///
/// Examples:
///   fix_spaces("Example") == "Example"
///   fix_spaces("Example 1") == "Example_1"
///   fix_spaces(" Example 2") == "_Example_2"
///   fix_spaces(" Example   3") == "_Example-3"
std::string fix_spaces(const std::string& text) {
    // The byte 0x20 never occurs inside a multi-byte UTF-8 sequence, so a scan
    // of the bytes is safe.
    std::string result;
    result.reserve(text.size());
    std::size_t i = 0;
    while (i < text.size()) {
        if (text[i] != ' ') {
            result.push_back(text[i]);
            ++i;
            continue;
        }
        std::size_t end = i;
        while (end < text.size() && text[end] == ' ') {
            ++end;
        }
        const std::size_t run = end - i;
        if (run > 2) {
            result.push_back('-');
        } else {
            result.append(run, '_');
        }
        i = end;
    }
    return result;
}
