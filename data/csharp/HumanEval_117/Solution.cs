public static class Solution
{
    /// <summary>
    /// Given a string <paramref name="s"/> and a natural number <paramref name="n"/>,
    /// returns a list of all words from <paramref name="s"/> that contain exactly
    /// <paramref name="n"/> consonants, in the order these words appear in <paramref name="s"/>.
    /// If <paramref name="s"/> is empty, returns an empty list.
    /// </summary>
    /// <remarks>
    /// You may assume the input string contains only letters and spaces.
    /// </remarks>
    /// <example>
    /// <code>
    /// SelectWords("Mary had a little lamb", 4) => ["little"]
    /// SelectWords("Mary had a little lamb", 3) => ["Mary", "lamb"]
    /// SelectWords("simple white space", 2) => []
    /// SelectWords("Hello world", 4) => ["world"]
    /// SelectWords("Uncle sam", 3) => ["Uncle"]
    /// </code>
    /// </example>
    public static List<string> SelectWords(string s, long n)
    {
        return s.Split(' ', StringSplitOptions.RemoveEmptyEntries)
            .Where(word => word.Count(IsConsonant) == n)
            .ToList();
    }

    private static bool IsConsonant(char c) => !"aeiouAEIOU".Contains(c);
}
