#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// The input to this function is a string that represents multiple groups of
/// nested parentheses separated by spaces.
/// For each group, returns the deepest level of nesting of parentheses.
/// E.g. (()()) has a maximum of two levels of nesting while ((())) has three.
///
/// Example:
///   parse_nested_parens("(()()) ((())) () ((())()())")  // returns {2, 3, 1, 3}
std::vector<std::int64_t> parse_nested_parens(const std::string& paren_string) {
    throw std::logic_error("not implemented");
}
