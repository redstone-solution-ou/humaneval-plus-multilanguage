public static class Solution
{
    /// <summary>
    /// Returns the number of vowels in the word <paramref name="s"/>.
    /// Vowels in this case are 'a', 'e', 'i', 'o' and 'u'. Here, 'y' is also a
    /// vowel, but only when it is at the end of the given word.
    /// Both uppercase and lowercase letters count.
    /// </summary>
    /// <param name="s">A string representing a word.</param>
    /// <returns>The number of vowels in the word.</returns>
    /// <example>
    /// <code>
    /// Solution.VowelsCount("abcde") // returns 2
    /// Solution.VowelsCount("ACEDY") // returns 3
    /// </code>
    /// </example>
    public static long VowelsCount(string s)
    {
        long count = 0;
        foreach (char ch in s)
        {
            if (IsVowel(ch))
            {
                count++;
            }
        }

        if (s.Length > 0 && s[^1] is 'y' or 'Y')
        {
            count++;
        }

        return count;
    }

    private static bool IsVowel(char ch) =>
        ch is 'a' or 'e' or 'i' or 'o' or 'u'
            or 'A' or 'E' or 'I' or 'O' or 'U';
}
