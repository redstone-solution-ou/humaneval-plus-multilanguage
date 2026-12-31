public static class Solution
{
    /// <summary>
    /// Returns the sum of the character codes (ASCII codes) of the uppercase
    /// characters in <paramref name="s"/>. All other characters are ignored.
    /// </summary>
    /// <param name="s">The input string, which may be empty.</param>
    /// <returns>
    /// The sum of the codes of the uppercase characters, or 0 if there are none.
    /// </returns>
    /// <example>
    /// <code>
    /// DigitSum("")        => 0
    /// DigitSum("abAB")    => 131
    /// DigitSum("abcCd")   => 67
    /// DigitSum("helloE")  => 69
    /// DigitSum("woArBld") => 131
    /// DigitSum("aAaaaXa") => 153
    /// </code>
    /// </example>
    public static long DigitSum(string s)
    {
        long sum = 0;
        foreach (char c in s)
        {
            if (char.IsUpper(c))
            {
                sum += c;
            }
        }

        return sum;
    }
}
