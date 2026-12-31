public static class Solution
{
    /// <summary>
    /// Determines whether a string that contains only square brackets has a valid
    /// subsequence of brackets in which at least one bracket is nested.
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
        // A subsequence need not be contiguous. A nested valid subsequence exists exactly
        // when "[[]]" is a subsequence: the second '[' comes before the second-to-last ']'.
        int firstOpen = brackets.IndexOf('[');
        if (firstOpen < 0)
        {
            return false;
        }
        int secondOpen = brackets.IndexOf('[', firstOpen + 1);
        if (secondOpen < 0)
        {
            return false;
        }
        int lastClose = brackets.LastIndexOf(']');
        if (lastClose <= 0)
        {
            return false;
        }
        int previousClose = brackets.LastIndexOf(']', lastClose - 1);
        return previousClose > secondOpen;
    }
}
