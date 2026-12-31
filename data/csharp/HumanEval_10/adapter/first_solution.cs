public static class Solution
{
    /// <summary>
    /// Tests whether the given string is a palindrome.
    /// </summary>
    public static bool IsPalindrome(string text)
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

    /// <summary>
    /// Finds the shortest palindrome that begins with the supplied string.
    /// </summary>
    /// <remarks>
    /// The idea of the algorithm is simple:
    /// <list type="bullet">
    /// <item><description>Find the longest suffix of the supplied string that is a palindrome.</description></item>
    /// <item><description>Append to the end of the string the reverse of the prefix that comes before the palindromic suffix.</description></item>
    /// </list>
    /// </remarks>
    /// <param name="text">The string that the palindrome must begin with.</param>
    /// <returns>The shortest palindrome that begins with <paramref name="text"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.MakePalindrome("")     // returns ""
    /// Solution.MakePalindrome("cat")  // returns "catac"
    /// Solution.MakePalindrome("cata") // returns "catac"
    /// </code>
    /// </example>
    public static string MakePalindrome(string text)
    {
        int prefixLength = 0;
        while (!IsPalindrome(text.Substring(prefixLength)))
        {
            prefixLength++;
        }

        char[] prefix = text.Substring(0, prefixLength).ToCharArray();
        Array.Reverse(prefix);
        return text + new string(prefix);
    }
}
