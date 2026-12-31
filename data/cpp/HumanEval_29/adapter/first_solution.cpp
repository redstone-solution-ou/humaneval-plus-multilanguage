#include <stdexcept>
#include <string>
#include <vector>

/// Filters a list of strings, keeping only the ones that start with a given prefix.
///
/// The kept strings stay in their original order, and duplicates are preserved.
/// Every string starts with the empty prefix.
///
/// The strings are valid UTF-8 and may hold non-ASCII text. A character is a
/// Unicode code point, not a byte or a UTF-16 unit.
///
/// Examples:
///   filter_by_prefix({}, "a")                             returns {}
///   filter_by_prefix({"abc", "bcd", "cde", "array"}, "a") returns {"abc", "array"}
std::vector<std::string> filter_by_prefix(const std::vector<std::string>& strings, const std::string& prefix) {
    // For valid UTF-8, a prefix in bytes is also a prefix in code points.
    std::vector<std::string> result;
    for (const std::string& s : strings) {
        if (s.starts_with(prefix)) {
            result.push_back(s);
        }
    }
    return result;
}
