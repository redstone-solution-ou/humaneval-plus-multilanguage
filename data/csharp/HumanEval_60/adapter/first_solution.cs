public static class Solution
{
    /// <summary>
    /// Returns the sum of the integers from 1 to <paramref name="n"/>, inclusive.
    /// </summary>
    /// <example>
    /// <code>
    /// SumToN(30)  // returns 465
    /// SumToN(100) // returns 5050
    /// SumToN(5)   // returns 15
    /// SumToN(10)  // returns 55
    /// SumToN(1)   // returns 1
    /// </code>
    /// </example>
    public static long SumToN(long n)
    {
        if (n <= 0)
        {
            return 0;
        }

        // Halve the even factor first, so the intermediate product stays small.
        return n % 2 == 0 ? n / 2 * (n + 1) : (n + 1) / 2 * n;
    }
}
