public static class Solution
{
    /// <summary>
    /// Returns the word with the maximum number of unique characters.
    /// If several words have the maximum number of unique characters, returns the one
    /// that comes first in lexicographical (ordinal) order.
    /// </summary>
    /// <param name="words">A non-empty list of different words.</param>
    /// <returns>The word with the most unique characters.</returns>
    /// <example>
    /// <code>
    /// FindMax(["name", "of", "string"]) == "string"
    /// FindMax(["name", "enam", "game"]) == "enam"
    /// FindMax(["aaaaaaa", "bb", "cc"]) == "aaaaaaa"
    /// </code>
    /// </example>
    public static string FindMax(IReadOnlyList<string> words)
    {
        return words
            .OrderByDescending(word => word.Distinct().Count())
            .ThenBy(word => word, StringComparer.Ordinal)
            .First();
    }
}
