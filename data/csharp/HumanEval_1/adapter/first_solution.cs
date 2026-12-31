using System.Text;

public static class Solution
{
    /// <summary>
    /// The input is a string that contains multiple groups of nested parentheses.
    /// Separates those groups into separate strings and returns the list of those.
    /// Separate groups are balanced (each open parenthesis is properly closed) and not nested within each other.
    /// Any spaces in the input string are ignored.
    /// </summary>
    /// <example>
    /// <code>
    /// SeparateParenGroups("( ) (( )) (( )( ))") // returns ["()", "(())", "(()())"]
    /// </code>
    /// </example>
    /// <param name="parenString">The string of parenthesis groups, possibly with spaces.</param>
    /// <returns>The top-level balanced groups, in order, without spaces.</returns>
    public static List<string> SeparateParenGroups(string parenString)
    {
        var groups = new List<string>();
        var current = new StringBuilder();
        int depth = 0;

        foreach (char ch in parenString)
        {
            if (ch == '(')
            {
                depth++;
                current.Append(ch);
            }
            else if (ch == ')')
            {
                depth--;
                current.Append(ch);

                if (depth == 0)
                {
                    groups.Add(current.ToString());
                    current.Clear();
                }
            }
        }

        return groups;
    }
}
