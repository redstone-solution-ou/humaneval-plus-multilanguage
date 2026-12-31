public static class Solution
{
    /// <summary>
    /// Given a string <paramref name="s"/>, counts the uppercase vowels
    /// (A, E, I, O, U) at even indices (zero-based).
    /// </summary>
    /// <param name="s">The string to examine.</param>
    /// <returns>The number of uppercase vowels at even indices.</returns>
    /// <example>
    /// <code>
    /// Solution.CountUpper("aBCdEf")  // returns 1
    /// Solution.CountUpper("abcdefg") // returns 0
    /// Solution.CountUpper("dBBE")    // returns 0
    /// </code>
    /// </example>
    public static long CountUpper(string s)
    {
        long count = 0;
        for (int i = 0; i < s.Length; i += 2)
        {
            if (s[i] is 'A' or 'E' or 'I' or 'O' or 'U')
            {
                count++;
            }
        }
        return count;
    }
}
