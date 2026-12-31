public static class Solution
{
    /// <summary>
    /// The input to this method is a string that represents multiple groups of nested parentheses,
    /// separated by spaces. For each group, returns the deepest level of nesting of parentheses.
    /// For example, <c>(()())</c> has a maximum of two levels of nesting, while <c>((()))</c> has three.
    /// </summary>
    /// <example>
    /// <code>
    /// ParseNestedParens("(()()) ((())) () ((())()())") // returns [2, 3, 1, 3]
    /// </code>
    /// </example>
    public static List<long> ParseNestedParens(string parenString)
    {
        return parenString
            .Split(' ', StringSplitOptions.RemoveEmptyEntries)
            .Select(MaxDepth)
            .ToList();
    }

    private static long MaxDepth(string group)
    {
        long depth = 0;
        long maxDepth = 0;
        foreach (char c in group)
        {
            if (c == '(')
            {
                depth++;
                maxDepth = Math.Max(maxDepth, depth);
            }
            else if (c == ')')
            {
                depth--;
            }
        }
        return maxDepth;
    }
}
