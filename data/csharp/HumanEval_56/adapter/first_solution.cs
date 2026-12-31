public static class Solution
{
    /// <summary>
    /// Determines whether every opening bracket has a corresponding closing bracket.
    /// </summary>
    /// <param name="brackets">A string of '&lt;' and '&gt;' characters.</param>
    /// <returns>
    /// <c>true</c> if every opening bracket has a corresponding closing bracket;
    /// otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code><![CDATA[
    /// Solution.CorrectBracketing("<")      // false
    /// Solution.CorrectBracketing("<>")     // true
    /// Solution.CorrectBracketing("<<><>>") // true
    /// Solution.CorrectBracketing("><<>")   // false
    /// ]]></code>
    /// </example>
    public static bool CorrectBracketing(string brackets)
    {
        int depth = 0;
        foreach (char bracket in brackets)
        {
            if (bracket == '<')
            {
                depth++;
            }
            else if (bracket == '>')
            {
                depth--;
            }

            if (depth < 0)
            {
                return false;
            }
        }

        return depth == 0;
    }
}
