#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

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
    throw std::logic_error("not implemented");
}
