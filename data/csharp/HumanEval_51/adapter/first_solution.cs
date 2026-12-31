public static class Solution
{
    /// <summary>
    /// Returns <paramref name="text"/> without its vowels
    /// (a, e, i, o and u, in lowercase and in uppercase).
    /// </summary>
    /// <example>
    /// <code>
    /// RemoveVowels("")                  // returns ""
    /// RemoveVowels("abcdef\nghijklm")   // returns "bcdf\nghjklm"
    /// RemoveVowels("abcdef")            // returns "bcdf"
    /// RemoveVowels("aaaaa")             // returns ""
    /// RemoveVowels("aaBAA")             // returns "B"
    /// RemoveVowels("zbcd")              // returns "zbcd"
    /// </code>
    /// </example>
    public static string RemoveVowels(string text)
    {
        return string.Concat(text.Where(c => !IsVowel(c)));
    }

    private static bool IsVowel(char c) =>
        c is 'a' or 'e' or 'i' or 'o' or 'u'
          or 'A' or 'E' or 'I' or 'O' or 'U';
}
