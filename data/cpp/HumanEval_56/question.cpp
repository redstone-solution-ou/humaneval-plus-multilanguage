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
    throw std::logic_error("not implemented");
}
