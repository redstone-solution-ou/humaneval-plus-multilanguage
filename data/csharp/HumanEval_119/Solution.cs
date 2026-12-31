public static class Solution
{
    /// <summary>
    /// You are given a list of two strings, both of which consist of open
    /// parentheses '(' or close parentheses ')' only.
    /// Your job is to check if it is possible to concatenate the two strings in
    /// some order, so that the resulting string is good.
    /// A string S is considered to be good if and only if all parentheses in S
    /// are balanced. For example: the string "(())()" is good, while the string
    /// "())" is not.
    /// </summary>
    /// <param name="strings">A list of exactly two strings of parentheses.</param>
    /// <returns>"Yes" if there is a way to make a good string, and "No" otherwise.</returns>
    /// <example>
    /// <code>
    /// Solution.MatchParens(["()(", ")"]) == "Yes"
    /// Solution.MatchParens([")", ")"]) == "No"
    /// </code>
    /// </example>
    public static string MatchParens(IReadOnlyList<string> strings)
    {
        string first = strings[0];
        string second = strings[1];
        return IsBalanced(first + second) || IsBalanced(second + first) ? "Yes" : "No";
    }

    private static bool IsBalanced(string s)
    {
        int depth = 0;
        foreach (char ch in s)
        {
            depth += ch == '(' ? 1 : -1;
            if (depth < 0)
            {
                return false;
            }
        }
        return depth == 0;
    }
}
