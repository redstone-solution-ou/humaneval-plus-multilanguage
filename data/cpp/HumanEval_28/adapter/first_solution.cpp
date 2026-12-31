#include <stdexcept>
#include <string>
#include <vector>

/// Concatenates a list of strings into a single string.
///
/// The strings are UTF-8 encoded and may contain non-ASCII text. A character
/// of the problem is a Unicode code point, not a byte or a UTF-16 unit.
///
/// @param strings The strings to concatenate, in order.
/// @return The concatenation of all the strings, UTF-8 encoded; the empty
///         string if `strings` is empty.
///
/// Examples:
///   concatenate({})              returns ""
///   concatenate({"a", "b", "c"}) returns "abc"
std::string concatenate(const std::vector<std::string>& strings) {
    std::string result;
    for (const std::string& s : strings) {
        result += s;
    }
    return result;
}
