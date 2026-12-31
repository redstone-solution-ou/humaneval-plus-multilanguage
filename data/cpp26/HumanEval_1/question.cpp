#include <stdexcept>
#include <string>
#include <string_view>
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
    throw std::logic_error("not implemented");
}
