#include <algorithm>
#include <cstddef>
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
    // A subsequence need not be consecutive. A valid subsequence with a nested
    // bracket holds two opening brackets before two closing brackets, and
    // "[[]]" is itself one: look for "[[]]" as a subsequence, with the two
    // earliest opening brackets.
    const std::size_t first = brackets.find('[');
    if (first == std::string_view::npos) {
        return false;
    }
    const std::size_t second = brackets.find('[', first + 1);
    if (second == std::string_view::npos) {
        return false;
    }
    return std::ranges::count(brackets.substr(second + 1), ']') >= 2;
}
