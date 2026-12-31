public static class Solution
{
    /// <summary>
    /// Given two strings <paramref name="s"/> and <paramref name="c"/>, deletes all the characters
    /// in <paramref name="s"/> that are equal to any character in <paramref name="c"/>,
    /// then checks whether the resulting string is a palindrome.
    /// A string is called a palindrome if it reads the same backward as forward.
    /// </summary>
    /// <param name="s">The string to delete characters from.</param>
    /// <param name="c">The characters to delete.</param>
    /// <returns>
    /// A tuple containing the resulting string and <c>true</c> or <c>false</c> for the palindrome check.
    /// </returns>
    /// <example>
    /// <code>
    /// ReverseDelete("abcde", "ae")     // returns ("bcd", false)
    /// ReverseDelete("abcdef", "b")     // returns ("acdef", false)
    /// ReverseDelete("abcdedcba", "ab") // returns ("cdedc", true)
    /// </code>
    /// </example>
    public static (string Result, bool IsPalindrome) ReverseDelete(string s, string c)
    {
        var deleted = new HashSet<char>(c);
        string result = string.Concat(s.Where(ch => !deleted.Contains(ch)));
        return (result, IsPalindrome(result));
    }

    private static bool IsPalindrome(string text)
    {
        for (int i = 0, j = text.Length - 1; i < j; i++, j--)
        {
            if (text[i] != text[j])
            {
                return false;
            }
        }

        return true;
    }
}
