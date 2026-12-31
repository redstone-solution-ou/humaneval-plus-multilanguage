public static class Solution
{
    /// <summary>
    /// Given a non-negative integer <paramref name="n"/>, returns the sum of its decimal digits,
    /// written in binary.
    /// </summary>
    /// <param name="n">The integer whose digits are summed. Constraints: 0 ≤ n ≤ 10000.</param>
    /// <returns>The binary representation of the sum of the digits, without leading zeros.</returns>
    /// <example>
    /// <code>
    /// Solve(1000) // the sum of the digits is 1, the result is "1"
    /// Solve(150)  // the sum of the digits is 6, the result is "110"
    /// Solve(147)  // the sum of the digits is 12, the result is "1100"
    /// </code>
    /// </example>
    public static string Solve(long n)
    {
        long sum = 0;
        for (long rest = n; rest > 0; rest /= 10)
        {
            sum += rest % 10;
        }

        return Convert.ToString(sum, 2);
    }
}
