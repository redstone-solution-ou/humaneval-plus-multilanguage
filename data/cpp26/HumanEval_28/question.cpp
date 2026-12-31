#include <stdexcept>
#include <string>
#include <vector>

/// Concatenates a list of strings into a single string.
///
/// The strings are UTF-8 encoded and can hold non-ASCII text. A character is a
/// Unicode code point, not a byte: every character of the input appears
/// unchanged, and in the same order, in the result.
///
/// Examples:
///   concatenate({}) returns ""
///   concatenate({"a", "b", "c"}) returns "abc"
std::string concatenate(const std::vector<std::string>& strings) {
    throw std::logic_error("not implemented");
}
