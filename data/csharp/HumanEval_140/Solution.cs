using System.Text;

public static class Solution
{
    /// <summary>
    /// Replaces the spaces in <paramref name="text"/>: each run of more than 2 consecutive
    /// spaces becomes a single <c>-</c>, and every other space becomes an underscore <c>_</c>.
    /// </summary>
    /// <remarks>
    /// The text may contain non-ASCII characters. A character is a Unicode code point,
    /// not a byte or a UTF-16 code unit. Only the space character U+0020 counts as a space;
    /// all other characters are kept unchanged.
    /// </remarks>
    /// <param name="text">The text to transform.</param>
    /// <returns>The text with its spaces replaced.</returns>
    /// <example>
    /// <code>
    /// Solution.FixSpaces("Example") == "Example"
    /// Solution.FixSpaces("Example 1") == "Example_1"
    /// Solution.FixSpaces(" Example 2") == "_Example_2"
    /// Solution.FixSpaces(" Example   3") == "_Example-3"
    /// </code>
    /// </example>
    public static string FixSpaces(string text)
    {
        // Surrogate code units never equal ' ', so copying UTF-16 units keeps code points intact.
        var result = new StringBuilder(text.Length);
        int i = 0;
        while (i < text.Length)
        {
            if (text[i] != ' ')
            {
                result.Append(text[i]);
                i++;
                continue;
            }

            int start = i;
            while (i < text.Length && text[i] == ' ')
            {
                i++;
            }

            int run = i - start;
            if (run > 2)
            {
                result.Append('-');
            }
            else
            {
                result.Append('_', run);
            }
        }

        return result.ToString();
    }
}
