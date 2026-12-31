public static class Solution
{
    /// <summary>
    /// Determines whether a string that contains only square brackets has a valid
    /// (balanced) subsequence of brackets in which at least one bracket is nested.
    /// </summary>
    /// <param name="brackets">A string that contains only the characters '[' and ']'.</param>
    /// <returns>
    /// <c>true</c> if and only if there is a valid subsequence of brackets where at least
    /// one bracket in the subsequence is nested; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// IsNested("[[]]")         // true
    /// IsNested("[]]]]]]][[[[[]") // false
    /// IsNested("[][]")         // false
    /// IsNested("[]")           // false
    /// IsNested("[[][]]")       // true
    /// IsNested("[[]][[")       // true
    /// </code>
    /// </example>
    public static bool IsNested(string brackets)
    {
        // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
        const string pattern = "[[]]";
        int matched = 0;
        foreach (char c in brackets)
        {
            if (c == pattern[matched])
            {
                matched++;
                if (matched == pattern.Length)
                {
                    return true;
                }
            }
        }
        return false;
    }
}
