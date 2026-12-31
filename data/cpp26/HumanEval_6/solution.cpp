#include <algorithm>
#include <cstdint>
#include <ranges>
#include <stdexcept>
#include <string_view>
#include <vector>

/// Returns the deepest level of nesting in a single group of parentheses.
static std::int64_t max_nesting_depth(std::string_view group)
{
    std::int64_t depth = 0;
    std::int64_t max_depth = 0;
    for (char c : group) {
        if (c == '(') {
            ++depth;
            max_depth = std::max(max_depth, depth);
        } else {
            --depth;
        }
    }
    return max_depth;
}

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
    std::vector<std::int64_t> depths;
    for (auto part : std::views::split(paren_string, ' ')) {
        std::string_view group(part.begin(), part.end());
        if (!group.empty()) {
            depths.push_back(max_nesting_depth(group));
        }
    }
    return depths;
}
