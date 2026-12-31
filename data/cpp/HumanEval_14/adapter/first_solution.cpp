#include <cstddef>
#include <stdexcept>
#include <string>
#include <vector>

/// Returns all non-empty prefixes of the input string, from shortest to longest.
///
/// The string is valid UTF-8. A character is a Unicode code point, not a byte:
/// each prefix ends at a code point boundary, so a string of n code points has
/// exactly n prefixes. The prefixes are UTF-8 strings too.
///
/// Examples:
///   all_prefixes("abc")  // returns {"a", "ab", "abc"}
std::vector<std::string> all_prefixes(const std::string& string) {
    std::vector<std::string> result;
    for (std::size_t end = 1; end <= string.size(); ++end) {
        // A prefix is complete when the next byte is not a continuation byte.
        if (end == string.size() ||
            (static_cast<unsigned char>(string[end]) & 0xC0) != 0x80) {
            result.push_back(string.substr(0, end));
        }
    }
    return result;
}
