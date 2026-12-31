#include <stdexcept>
#include <string>
#include <vector>

static bool is_balanced(const std::string& s) {
    long long depth = 0;
    for (char ch : s) {
        depth += (ch == '(') ? 1 : -1;
        if (depth < 0) {
            return false;
        }
    }
    return depth == 0;
}

/// You are given a vector of two strings, both strings consist of open
/// parentheses '(' or close parentheses ')' only.
/// Your job is to check if it is possible to concatenate the two strings in
/// some order, that the resulting string will be good.
/// A string S is considered to be good if and only if all parentheses in S
/// are balanced. For example: the string "(())()" is good, while the string
/// "())" is not.
/// Return "Yes" if there's a way to make a good string, and return "No"
/// otherwise.
///
/// Examples:
///   match_parens({"()(", ")"}) == "Yes"
///   match_parens({")", ")"}) == "No"
std::string match_parens(const std::vector<std::string>& lst) {
    const std::string& a = lst.at(0);
    const std::string& b = lst.at(1);
    return is_balanced(a + b) || is_balanced(b + a) ? "Yes" : "No";
}
