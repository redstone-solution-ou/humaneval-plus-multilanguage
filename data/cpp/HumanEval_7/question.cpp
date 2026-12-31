#include <stdexcept>
#include <string>
#include <vector>

/// Filters a list of strings, keeping only the ones that contain the given
/// substring. The order of the kept strings is preserved.
///
/// Examples:
///   filter_by_substring({}, "a")
///     returns {}
///   filter_by_substring({"abc", "bacd", "cde", "array"}, "a")
///     returns {"abc", "bacd", "array"}
std::vector<std::string> filter_by_substring(const std::vector<std::string>& strings, const std::string& substring) {
    throw std::logic_error("not implemented");
}
