#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

static bool is_balanced(std::string_view s) {
    std::int64_t depth = 0;
    for (char ch : s) {
        depth += ch == '(' ? 1 : -1;
        if (depth < 0) {
            return false;
        }
    }
    return depth == 0;
}

/// You are given a vector of two strings, both of which consist of open
/// parentheses '(' or close parentheses ')' only.
/// Your job is to check if it is possible to concatenate the two strings in
/// some order so that the resulting string is good.
/// A string s is considered to be good if and only if all parentheses in s
/// are balanced. For example: the string "(())()" is good, while the string
/// "())" is not.
/// Return "Yes" if there is a way to make a good string, and "No" otherwise.
///
/// Examples:
///   match_parens({"()(", ")"}) == "Yes"
///   match_parens({")", ")"}) == "No"
std::string match_parens(const std::vector<std::string>& lst) {
    const std::string& a = lst.at(0);
    const std::string& b = lst.at(1);
    return is_balanced(a + b) || is_balanced(b + a) ? "Yes" : "No";
}
