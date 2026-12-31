using System.Text;

public static class Solution
{
    /// <summary>
    /// Given a string, finds out how many distinct characters (regardless of case) it consists of.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point (a <see cref="Rune"/>), not a byte or a UTF-16 code unit.
    /// The text may contain non-ASCII characters. Two characters are the same when their
    /// culture-invariant lowercase forms are equal.
    /// </remarks>
    /// <param name="text">The string to examine.</param>
    /// <returns>The number of distinct characters in <paramref name="text"/>, ignoring case.</returns>
    /// <example>
    /// <code>
    /// Solution.CountDistinctCharacters("xyzXYZ") // returns 3
    /// Solution.CountDistinctCharacters("Jerry")  // returns 4
    /// </code>
    /// </example>
    public static long CountDistinctCharacters(string text)
    {
        var seen = new HashSet<Rune>();
        foreach (Rune rune in text.EnumerateRunes())
        {
            seen.Add(Rune.ToLowerInvariant(rune));
        }
        return seen.Count;
    }
}
