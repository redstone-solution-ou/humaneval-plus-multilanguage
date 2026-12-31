public static class Solution
{
    /// <summary>
    /// You are given two words. Returns <c>true</c> if the second word or any of its
    /// rotations is a substring of the first word, and <c>false</c> otherwise.
    /// </summary>
    /// <param name="a">The word to search in.</param>
    /// <param name="b">The word whose rotations are searched for.</param>
    /// <returns>
    /// <c>true</c> if <paramref name="b"/> or any of its rotations is a substring of
    /// <paramref name="a"/>; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// CycPatternCheck("abcd", "abd")      // false
    /// CycPatternCheck("hello", "ell")     // true
    /// CycPatternCheck("whassup", "psus")  // false
    /// CycPatternCheck("abab", "baa")      // true
    /// CycPatternCheck("efef", "eeff")     // false
    /// CycPatternCheck("himenss", "simen") // true
    /// </code>
    /// </example>
    public static bool CycPatternCheck(string a, string b)
    {
        if (b.Length == 0)
        {
            return true;
        }

        if (b.Length > a.Length)
        {
            return false;
        }

        // Every rotation of b is a substring of length b.Length of b + b.
        string doubled = b + b;
        for (int i = 0; i < b.Length; i++)
        {
            if (a.Contains(doubled.Substring(i, b.Length), StringComparison.Ordinal))
            {
                return true;
            }
        }

        return false;
    }
}
