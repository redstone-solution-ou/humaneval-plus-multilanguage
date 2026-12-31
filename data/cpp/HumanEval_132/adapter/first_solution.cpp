#include <cstddef>
#include <stdexcept>
#include <string>

/// Checks whether a string of square brackets contains a nested pair.
///
/// The input string contains only the characters '[' and ']'.
/// Returns true if and only if there is a valid (balanced) subsequence of
/// brackets in which at least one bracket is nested inside another. The
/// characters of a subsequence do not have to be adjacent in the string.
///
/// Examples:
///   is_nested("[[]]")            returns true
///   is_nested("[]]]]]]][[[[[]")  returns false
///   is_nested("[][]")            returns false
///   is_nested("[]")              returns false
///   is_nested("[[][]]")          returns true
///   is_nested("[[]][[")          returns true
bool is_nested(const std::string& brackets) {
    // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    const std::string pattern = "[[]]";
    std::size_t matched = 0;
    for (char c : brackets) {
        if (c == pattern[matched]) {
            ++matched;
            if (matched == pattern.size()) {
                return true;
            }
        }
    }
    return false;
}
