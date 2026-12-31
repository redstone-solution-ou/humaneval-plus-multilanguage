#include <stdexcept>
#include <string>
#include <vector>

/// Splits a string containing multiple groups of nested parentheses into
/// separate strings, one per group, and returns them in order of appearance.
///
/// Separate groups are balanced (each open parenthesis is properly closed) and
/// are not nested within each other. Any spaces in the input are ignored.
///
/// Example:
///   separate_paren_groups("( ) (( )) (( )( ))")
///     // returns {"()", "(())", "(()())"}
std::vector<std::string> separate_paren_groups(const std::string& paren_string) {
    std::vector<std::string> groups;
    std::string current;
    int depth = 0;
    for (char ch : paren_string) {
        if (ch == '(') {
            ++depth;
            current += ch;
        } else if (ch == ')') {
            --depth;
            current += ch;
            if (depth == 0) {
                groups.push_back(current);
                current.clear();
            }
        }
    }
    return groups;
}
