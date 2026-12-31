#include <optional>
#include <stdexcept>
#include <string>
#include <vector>

/// Returns the longest string of `strings`. If several strings have the same
/// greatest length, returns the first one of them. Returns `std::nullopt` if
/// `strings` is empty.
///
/// The strings are valid UTF-8. The length of a string is its number of Unicode
/// code points, not its number of bytes.
///
/// Examples:
///   longest({})                  // std::nullopt
///   longest({"a", "b", "c"})     // "a"
///   longest({"a", "bb", "ccc"})  // "ccc"
std::optional<std::string> longest(const std::vector<std::string>& strings) {
    throw std::logic_error("not implemented");
}
