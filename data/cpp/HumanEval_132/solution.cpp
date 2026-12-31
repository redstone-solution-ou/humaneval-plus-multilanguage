#include <cstddef>
#include <stdexcept>
#include <string>

/// Checks whether a string of square brackets contains a nested pair.
///
/// The input string contains only the characters '[' and ']'.
/// Returns true if and only if there is a valid subsequence of brackets where
/// at least one bracket in the subsequence is nested.
///
/// Examples:
///   is_nested("[[]]")            returns true
///   is_nested("[]]]]]]][[[[[]")  returns false
///   is_nested("[][]")            returns false
///   is_nested("[]")              returns false
///   is_nested("[[][]]")          returns true
///   is_nested("[[]][[")          returns true
bool is_nested(const std::string& brackets) {
    // A subsequence need not be contiguous: the string has a nested one if and
    // only if it has the subsequence "[[]]", that is two opening brackets
    // followed by two closing brackets.
    int opened = 0;
    int closed = 0;
    for (const char ch : brackets) {
        if (ch == '[') {
            if (opened < 2) {
                ++opened;
            }
        } else if (ch == ']' && opened == 2) {
            if (++closed == 2) {
                return true;
            }
        }
    }
    return false;
}
