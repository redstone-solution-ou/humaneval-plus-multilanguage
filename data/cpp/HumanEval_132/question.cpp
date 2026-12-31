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
    throw std::logic_error("not implemented");
}
