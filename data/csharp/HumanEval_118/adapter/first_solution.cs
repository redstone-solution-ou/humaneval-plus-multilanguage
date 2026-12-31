public static class Solution
{
    /// <summary>
    /// Finds the vowel closest to the right end of <paramref name="word"/> that stands
    /// directly between two consonants (case sensitive).
    /// </summary>
    /// <remarks>
    /// Vowels at the beginning and at the end of the word do not count.
    /// You may assume that the given string contains English letters only.
    /// </remarks>
    /// <param name="word">The word to search.</param>
    /// <returns>
    /// A string that holds the vowel, in its original case, or an empty string if no vowel
    /// meets the condition.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.GetClosestVowel("yogurt") // "u"
    /// Solution.GetClosestVowel("FULL")   // "U"
    /// Solution.GetClosestVowel("quick")  // ""
    /// Solution.GetClosestVowel("ab")     // ""
    /// </code>
    /// </example>
    public static string GetClosestVowel(string word)
    {
        for (int i = word.Length - 2; i > 0; i--)
        {
            if (IsVowel(word[i]) && !IsVowel(word[i - 1]) && !IsVowel(word[i + 1]))
            {
                return word[i].ToString();
            }
        }

        return "";
    }

    private static bool IsVowel(char c) => "aeiouAEIOU".Contains(c);
}
