public static class Solution
{
    /// <summary>
    /// Filters a list of strings, keeping only the ones that start with the given prefix.
    /// The kept strings stay in their original order, and duplicates are preserved.
    /// </summary>
    /// <remarks>
    /// The strings may contain non-ASCII text. A character is a Unicode code point, not a byte
    /// or a UTF-16 code unit. Characters are compared exactly by code point: the comparison is
    /// case-sensitive, and it uses no culture rules and no Unicode normalization.
    /// </remarks>
    /// <param name="strings">The strings to filter.</param>
    /// <param name="prefix">The prefix to look for. Every string starts with the empty prefix.</param>
    /// <returns>A list of the strings that start with <paramref name="prefix"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.FilterByPrefix([], "a")                             // returns []
    /// Solution.FilterByPrefix(["abc", "bcd", "cde", "array"], "a") // returns ["abc", "array"]
    /// </code>
    /// </example>
    public static List<string> FilterByPrefix(List<string> strings, string prefix)
    {
        return strings.Where(s => s.StartsWith(prefix, StringComparison.Ordinal)).ToList();
    }
}
