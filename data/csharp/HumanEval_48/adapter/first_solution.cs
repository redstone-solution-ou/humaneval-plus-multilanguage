public static class Solution
{
    /// <summary>
    /// Checks whether the given string is a palindrome.
    /// </summary>
    /// <param name="text">The string to check.</param>
    /// <returns><c>true</c> if <paramref name="text"/> is a palindrome; otherwise, <c>false</c>.</returns>
    /// <example>
    /// <code>
    /// IsPalindrome("")      // true
    /// IsPalindrome("aba")   // true
    /// IsPalindrome("aaaaa") // true
    /// IsPalindrome("zbcd")  // false
    /// </code>
    /// </example>
    public static bool IsPalindrome(string text)
    {
        int[] runes = text.EnumerateRunes().Select(r => r.Value).ToArray();
        for (int i = 0, j = runes.Length - 1; i < j; i++, j--)
        {
            if (runes[i] != runes[j])
            {
                return false;
            }
        }
        return true;
    }
}
