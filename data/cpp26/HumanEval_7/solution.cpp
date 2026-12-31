#include <algorithm>
#include <iterator>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

/// Filters a list of strings, keeping only those that contain the given
/// substring. The kept strings stay in their original order.
///
/// Examples:
///   filter_by_substring({}, "a")
///     returns {}
///   filter_by_substring({"abc", "bacd", "cde", "array"}, "a")
///     returns {"abc", "bacd", "array"}
std::vector<std::string> filter_by_substring(const std::vector<std::string>& strings, std::string_view substring) {
    std::vector<std::string> result;
    std::ranges::copy_if(strings, std::back_inserter(result),
                         [substring](const std::string& s) { return s.contains(substring); });
    return result;
}
