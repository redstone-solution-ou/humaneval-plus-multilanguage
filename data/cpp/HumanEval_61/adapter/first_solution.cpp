#include <stdexcept>
#include <string>

/// Checks whether a string of brackets is balanced.
///
/// `brackets` is a string of '(' and ')'.
/// Returns true if every opening bracket has a corresponding closing bracket
/// (and every closing bracket matches an earlier opening bracket).
///
/// Examples:
///   correct_bracketing("(")      // returns false
///   correct_bracketing("()")     // returns true
///   correct_bracketing("(()())") // returns true
///   correct_bracketing(")(()")   // returns false
bool correct_bracketing(const std::string& brackets) {
    long long depth = 0;
    for (char c : brackets) {
        if (c == '(') {
            ++depth;
        } else if (c == ')') {
            if (--depth < 0) {
                return false;
            }
        }
    }
    return depth == 0;
}
