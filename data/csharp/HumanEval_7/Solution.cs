public static class Solution
{
    /// <summary>
    /// Filters a list of strings, keeping only the ones that contain the given substring.
    /// The comparison is ordinal (case-sensitive), and the original order is preserved.
    /// </summary>
    /// <example>
    /// <code>
    /// FilterBySubstring([], "a") // returns []
    /// FilterBySubstring(["abc", "bacd", "cde", "array"], "a") // returns ["abc", "bacd", "array"]
    /// </code>
    /// </example>
    /// <param name="strings">The strings to filter.</param>
    /// <param name="substring">The substring to look for.</param>
    /// <returns>The strings that contain <paramref name="substring"/>, in their original order.</returns>
    public static List<string> FilterBySubstring(List<string> strings, string substring)
    {
        return strings.Where(s => s.Contains(substring, StringComparison.Ordinal)).ToList();
    }
}
