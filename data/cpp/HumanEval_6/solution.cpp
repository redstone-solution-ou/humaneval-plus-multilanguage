#include <algorithm>
#include <cstdint>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

static std::int64_t max_nesting_depth(const std::string& group) {
    std::int64_t depth = 0;
    std::int64_t max_depth = 0;
    for (char c : group) {
        if (c == '(') {
            ++depth;
            max_depth = std::max(max_depth, depth);
        } else if (c == ')') {
            --depth;
        }
    }
    return max_depth;
}

/// The input to this function is a string that represents multiple groups of
/// nested parentheses separated by spaces.
/// For each group, returns the deepest level of nesting of parentheses.
/// E.g. (()()) has a maximum of two levels of nesting while ((())) has three.
///
/// Example:
///   parse_nested_parens("(()()) ((())) () ((())()())")  // returns {2, 3, 1, 3}
std::vector<std::int64_t> parse_nested_parens(const std::string& paren_string) {
    std::vector<std::int64_t> result;
    std::istringstream stream(paren_string);
    std::string group;
    while (stream >> group) {
        result.push_back(max_nesting_depth(group));
    }
    return result;
}
