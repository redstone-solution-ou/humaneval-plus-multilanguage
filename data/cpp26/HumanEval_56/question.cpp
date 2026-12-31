#include <stdexcept>
#include <string_view>

/// Checks whether a string of angle brackets is correctly balanced.
///
/// `brackets` is a string of '<' and '>'.
/// Returns true if every opening bracket has a corresponding closing bracket.
///
/// Examples:
///   correct_bracketing("<")      -> false
///   correct_bracketing("<>")     -> true
///   correct_bracketing("<<><>>") -> true
///   correct_bracketing("><<>")   -> false
bool correct_bracketing(std::string_view brackets) {
    throw std::logic_error("not implemented");
}
