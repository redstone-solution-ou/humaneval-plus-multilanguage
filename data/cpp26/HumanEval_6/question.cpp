#include <cstdint>
#include <stdexcept>
#include <string_view>
#include <vector>

/// The input is a string that holds multiple groups of nested parentheses,
/// separated by spaces. For each group, returns the deepest level of nesting
/// of its parentheses, in the order of the groups.
///
/// For example, (()()) has a maximum of two levels of nesting, while ((()))
/// has three.
///
/// Example:
///     parse_nested_parens("(()()) ((())) () ((())()())")
///     // returns {2, 3, 1, 3}
std::vector<std::int64_t> parse_nested_parens(std::string_view paren_string)
{
    throw std::logic_error("not implemented");
}
