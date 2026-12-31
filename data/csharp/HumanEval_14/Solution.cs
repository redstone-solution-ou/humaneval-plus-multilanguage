public static class Solution
{
    /// <summary>
    /// Returns a list of all non-empty prefixes of the input string, from shortest to longest.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit:
    /// a prefix never splits a surrogate pair.
    /// </remarks>
    /// <param name="text">The input string. It may contain non-ASCII text.</param>
    /// <returns>The prefixes of <paramref name="text"/>, or an empty list if it is empty.</returns>
    /// <example>
    /// <code>
    /// Solution.AllPrefixes("abc") // returns ["a", "ab", "abc"]
    /// </code>
    /// </example>
    public static List<string> AllPrefixes(string text)
    {
        var prefixes = new List<string>(text.Length);
        int end = 0;
        while (end < text.Length)
        {
            end += char.IsSurrogatePair(text, end) ? 2 : 1;
            prefixes.Add(text[..end]);
        }
        return prefixes;
    }
}
