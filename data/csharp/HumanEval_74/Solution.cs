public static class Solution
{
    /// <summary>
    /// Accepts two lists of strings and returns the list whose strings have the smaller
    /// total number of characters.
    /// If the two lists have the same total number of characters, returns the first list.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit:
    /// a character above U+FFFF (a surrogate pair in a C# string) counts as one character.
    /// </remarks>
    /// <param name="lst1">The first list of strings.</param>
    /// <param name="lst2">The second list of strings.</param>
    /// <returns>The list with the smaller total number of characters, or <paramref name="lst1"/> on a tie.</returns>
    /// <example>
    /// <code>
    /// TotalMatch([], []) => []
    /// TotalMatch(["hi", "admin"], ["hI", "Hi"]) => ["hI", "Hi"]
    /// TotalMatch(["hi", "admin"], ["hi", "hi", "admin", "project"]) => ["hi", "admin"]
    /// TotalMatch(["hi", "admin"], ["hI", "hi", "hi"]) => ["hI", "hi", "hi"]
    /// TotalMatch(["4"], ["1", "2", "3", "4", "5"]) => ["4"]
    /// </code>
    /// </example>
    public static List<string> TotalMatch(List<string> lst1, List<string> lst2)
    {
        return CountCharacters(lst1) <= CountCharacters(lst2) ? lst1 : lst2;
    }

    private static long CountCharacters(List<string> strings)
    {
        long total = 0;
        foreach (string s in strings)
        {
            foreach (var _ in s.EnumerateRunes())
            {
                total++;
            }
        }
        return total;
    }
}
