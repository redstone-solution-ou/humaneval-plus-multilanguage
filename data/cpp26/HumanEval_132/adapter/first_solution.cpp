#include <stdexcept>
#include <string_view>

/// Takes a string that contains only square brackets.
///
/// Returns true if and only if there is a valid subsequence of brackets
/// in which at least one bracket is nested.
///
/// Examples:
///   is_nested("[[]]") == true
///   is_nested("[]]]]]]][[[[[]") == false
///   is_nested("[][]") == false
///   is_nested("[]") == false
///   is_nested("[[][]]") == true
///   is_nested("[[]][[") == true
bool is_nested(std::string_view brackets) {
    // A nested pair exists exactly when "[[]]" is a subsequence of the input.
    constexpr std::string_view pattern = "[[]]";
    std::size_t matched = 0;
    for (char c : brackets) {
        if (c == pattern[matched] && ++matched == pattern.size()) {
            return true;
        }
    }
    return false;
}
