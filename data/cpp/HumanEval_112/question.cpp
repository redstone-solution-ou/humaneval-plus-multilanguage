#include <stdexcept>
#include <string>
#include <utility>

/// Deletes from `s` every character that is equal to any character in `c`,
/// then checks whether the resulting string is a palindrome.
///
/// A string is called a palindrome if it reads the same backward as forward.
/// Both strings are valid UTF-8, and a character is a Unicode code point
/// (for ASCII text, a single `char`).
///
/// @param s The string to filter.
/// @param c The characters to delete from `s`.
/// @return A pair of the resulting string and `true` if it is a palindrome,
///         `false` otherwise.
///
/// Examples:
///   reverse_delete("abcde", "ae")      returns {"bcd", false}
///   reverse_delete("abcdef", "b")      returns {"acdef", false}
///   reverse_delete("abcdedcba", "ab")  returns {"cdedc", true}
std::pair<std::string, bool> reverse_delete(const std::string& s, const std::string& c) {
    throw std::logic_error("not implemented");
}
