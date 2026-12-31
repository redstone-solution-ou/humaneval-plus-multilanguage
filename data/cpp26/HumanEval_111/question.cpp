#include <algorithm>
#include <cstdint>
#include <map>
#include <ranges>
#include <stdexcept>
#include <string>
#include <string_view>

/// Given a string of space-separated lowercase letters, returns a map from
/// each letter with the most repetitions to its count.
/// If several letters have the same highest count, returns all of them.
///
/// The string is UTF-8 encoded and may contain non-ASCII letters. A letter is
/// a Unicode code point, not a byte: each key of the result is a std::string
/// that holds the complete UTF-8 encoding of one letter.
///
/// Examples:
///   histogram("a b c")     returns {{"a", 1}, {"b", 1}, {"c", 1}}
///   histogram("a b b a")   returns {{"a", 2}, {"b", 2}}
///   histogram("a b c a b") returns {{"a", 2}, {"b", 2}}
///   histogram("b b b b a") returns {{"b", 4}}
///   histogram("")          returns {}
std::map<std::string, std::int64_t> histogram(std::string_view test) {
    throw std::logic_error("not implemented");
}
