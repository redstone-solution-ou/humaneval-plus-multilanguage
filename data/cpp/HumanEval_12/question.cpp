#include <optional>
#include <stdexcept>
#include <string>
#include <vector>

/// Returns the longest string of a vector of strings.
///
/// If several strings share the greatest length, returns the first of them.
/// Returns std::nullopt if the vector is empty.
///
/// The strings are valid UTF-8 and may hold non-ASCII text. The length of a
/// string is its number of characters, where a character is a Unicode code
/// point, not a byte or a UTF-16 unit.
///
/// Examples:
///   longest({})                 returns std::nullopt
///   longest({"a", "b", "c"})    returns "a"
///   longest({"a", "bb", "ccc"}) returns "ccc"
std::optional<std::string> longest(const std::vector<std::string>& strings) {
    throw std::logic_error("not implemented");
}
