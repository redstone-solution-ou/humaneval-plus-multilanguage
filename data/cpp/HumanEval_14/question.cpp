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
    throw std::logic_error("not implemented");
}
