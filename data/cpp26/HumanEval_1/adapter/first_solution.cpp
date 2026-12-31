#include <stdexcept>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

/// The input to this function is a string containing multiple groups of nested
/// parentheses. Your goal is to separate those groups into separate strings and
/// return a vector of those.
///
/// Separate groups are balanced (each open brace is properly closed) and not
/// nested within each other. Ignore any spaces in the input string.
///
/// Example:
///   separate_paren_groups("( ) (( )) (( )( ))")
///     // returns {"()", "(())", "(()())"}
std::vector<std::string> separate_paren_groups(std::string_view paren_string) {
    std::vector<std::string> groups;
    std::string current;
    int depth = 0;
    for (const char ch : paren_string) {
        if (ch == '(') {
            ++depth;
            current.push_back(ch);
        } else if (ch == ')') {
            --depth;
            current.push_back(ch);
            if (depth == 0) {
                groups.push_back(std::exchange(current, {}));
            }
        }
    }
    return groups;
}
