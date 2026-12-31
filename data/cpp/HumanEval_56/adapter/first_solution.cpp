#include <stdexcept>
#include <string>

/// Checks whether a string of angle brackets is correctly balanced.
///
/// `brackets` is a string of '<' and '>'.
/// Returns true if every opening bracket has a corresponding closing bracket.
///
/// Examples:
///   correct_bracketing("<")      // returns false
///   correct_bracketing("<>")     // returns true
///   correct_bracketing("<<><>>") // returns true
///   correct_bracketing("><<>")   // returns false
bool correct_bracketing(const std::string& brackets) {
    long long depth = 0;
    for (char c : brackets) {
        if (c == '<') {
            ++depth;
        } else if (c == '>') {
            --depth;
            if (depth < 0) {
                return false;
            }
        }
    }
    return depth == 0;
}
