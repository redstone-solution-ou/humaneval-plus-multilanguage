public static class Solution
{
    /// <summary>
    /// Returns the longest string of a list. If several strings share the greatest length,
    /// returns the first of them. Returns <c>null</c> if the list is empty.
    /// </summary>
    /// <remarks>
    /// The length of a string is its number of Unicode code points, not its number of bytes
    /// or UTF-16 code units: a character above U+FFFF (a surrogate pair) counts as one.
    /// </remarks>
    /// <param name="strings">The strings to compare.</param>
    /// <returns>The first longest string, or <c>null</c> if the list is empty.</returns>
    /// <example>
    /// <code>
    /// Solution.Longest([])                  // null
    /// Solution.Longest(["a", "b", "c"])     // "a"
    /// Solution.Longest(["a", "bb", "ccc"])  // "ccc"
    /// </code>
    /// </example>
    public static string? Longest(IReadOnlyList<string> strings)
    {
        string? longest = null;
        int maxLength = -1;

        foreach (string s in strings)
        {
            int length = CodePointCount(s);
            if (length > maxLength)
            {
                longest = s;
                maxLength = length;
            }
        }

        return longest;
    }

    private static int CodePointCount(string s)
    {
        int count = 0;
        foreach (var _ in s.EnumerateRunes())
        {
            count++;
        }

        return count;
    }
}
