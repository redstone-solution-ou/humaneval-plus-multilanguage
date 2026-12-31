public static class Solution
{
    /// <summary>
    /// Determines whether the string <paramref name="s"/> is happy.
    /// A string is happy if its length is at least 3 and every 3 consecutive letters are distinct.
    /// </summary>
    /// <param name="s">The string to check.</param>
    /// <returns><c>true</c> if the string is happy; otherwise, <c>false</c>.</returns>
    /// <example>
    /// <code>
    /// IsHappy("a")    // => false
    /// IsHappy("aa")   // => false
    /// IsHappy("abcd") // => true
    /// IsHappy("aabb") // => false
    /// IsHappy("adb")  // => true
    /// IsHappy("xyy")  // => false
    /// </code>
    /// </example>
    public static bool IsHappy(string s)
    {
        if (s.Length < 3)
        {
            return false;
        }

        for (int i = 2; i < s.Length; i++)
        {
            if (s[i] == s[i - 1] || s[i] == s[i - 2] || s[i - 1] == s[i - 2])
            {
                return false;
            }
        }

        return true;
    }
}
