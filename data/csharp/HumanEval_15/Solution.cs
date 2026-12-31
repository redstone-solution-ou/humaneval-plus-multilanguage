using System.Text;

public static class Solution
{
    /// <summary>
    /// Returns a string containing the space-delimited numbers from 0 up to
    /// <paramref name="n"/>, inclusive.
    /// </summary>
    /// <param name="n">The last number of the sequence (non-negative).</param>
    /// <returns>The numbers from 0 to <paramref name="n"/>, separated by single spaces.</returns>
    /// <example>
    /// <code>
    /// Solution.StringSequence(0) // "0"
    /// Solution.StringSequence(5) // "0 1 2 3 4 5"
    /// </code>
    /// </example>
    public static string StringSequence(long n)
    {
        var builder = new StringBuilder();
        for (long i = 0; i <= n; i++)
        {
            if (i > 0)
            {
                builder.Append(' ');
            }
            builder.Append(i);
        }
        return builder.ToString();
    }
}
