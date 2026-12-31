#include <cstdint>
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
    std::int64_t depth = 0;
    for (const char c : brackets) {
        if (c == '<') {
            ++depth;
        } else if (c == '>') {
            if (--depth < 0) {
                return false;
            }
        }
    }
    return depth == 0;
}
