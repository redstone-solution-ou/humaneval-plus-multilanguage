public static class Solution
{
    /// <summary>
    /// Finds how many times a given substring can be found in the original string.
    /// Overlapping occurrences are counted.
    /// </summary>
    /// <example>
    /// <code>
    /// HowManyTimes("", "a")      // returns 0
    /// HowManyTimes("aaa", "a")   // returns 3
    /// HowManyTimes("aaaa", "aa") // returns 3
    /// </code>
    /// </example>
    public static long HowManyTimes(string text, string substring)
    {
        long count = 0;
        for (int i = 0; i <= text.Length - substring.Length; i++)
        {
            if (string.CompareOrdinal(text, i, substring, 0, substring.Length) == 0)
            {
                count++;
            }
        }
        return count;
    }
}
