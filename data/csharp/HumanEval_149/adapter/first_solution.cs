public static class Solution
{
    /// <summary>
    /// Removes the strings that have an odd length from a list of strings,
    /// and returns the remaining strings in sorted order.
    /// </summary>
    /// <remarks>
    /// The result is sorted by the length of each string, in ascending order.
    /// Strings of the same length are sorted alphabetically, by ordinal comparison
    /// (<see cref="StringComparer.Ordinal"/>).
    /// The list may contain duplicates, and the result keeps them.
    /// </remarks>
    /// <param name="words">The list of strings to filter and sort.</param>
    /// <returns>A list of the strings of even length, in sorted order.</returns>
    /// <example>
    /// <code>
    /// SortedListSum(["aa", "a", "aaa"])       // returns ["aa"]
    /// SortedListSum(["ab", "a", "aaa", "cd"]) // returns ["ab", "cd"]
    /// </code>
    /// </example>
    public static List<string> SortedListSum(List<string> words)
    {
        return words
            .Where(word => word.Length % 2 == 0)
            .OrderBy(word => word.Length)
            .ThenBy(word => word, StringComparer.Ordinal)
            .ToList();
    }
}
