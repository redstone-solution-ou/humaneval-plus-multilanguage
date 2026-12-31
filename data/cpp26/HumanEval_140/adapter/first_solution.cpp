#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>

/// Given a string `text`, replace all spaces in it with underscores, and if the
/// string has more than 2 consecutive spaces, replace that whole run of
/// consecutive spaces with a single '-'.
///
/// `text` is UTF-8 encoded, and so is the result. A character is a Unicode code
/// point, not a byte. A space is the character U+0020; all other characters,
/// including non-ASCII ones, are kept unchanged.
///
/// Examples:
///   fix_spaces("Example") == "Example"
///   fix_spaces("Example 1") == "Example_1"
///   fix_spaces(" Example 2") == "_Example_2"
///   fix_spaces(" Example   3") == "_Example-3"
std::string fix_spaces(std::string_view text) {
    // In UTF-8 the byte 0x20 only ever encodes U+0020, so a byte scan is safe.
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
