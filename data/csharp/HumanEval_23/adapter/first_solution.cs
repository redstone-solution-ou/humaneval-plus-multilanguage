public static class Solution
{
    /// <summary>
    /// Returns the length of the given string, in characters.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit:
    /// a surrogate pair counts as one character.
    /// </remarks>
    /// <param name="text">The string to measure. It may contain non-ASCII text.</param>
    /// <returns>The number of Unicode code points in <paramref name="text"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.Strlen("")    // returns 0
    /// Solution.Strlen("abc") // returns 3
    /// </code>
    /// </example>
    public static long Strlen(string text)
    {
        long count = 0;
        foreach (var _ in text.EnumerateRunes())
        {
            count++;
        }
        return count;
    }
}
