#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

/// Filters a list of strings, keeping only the ones that start with the given
/// prefix. The kept strings stay in their original order, duplicates included.
///
/// All strings are UTF-8 encoded and may contain non-ASCII text. A character is
/// a Unicode code point, not a byte or a UTF-16 unit.
///
/// Examples:
///   filter_by_prefix({}, "a")                             // returns {}
///   filter_by_prefix({"abc", "bcd", "cde", "array"}, "a") // returns {"abc", "array"}
std::vector<std::string> filter_by_prefix(const std::vector<std::string>& strings, std::string_view prefix) {
    throw std::logic_error("not implemented");
}
