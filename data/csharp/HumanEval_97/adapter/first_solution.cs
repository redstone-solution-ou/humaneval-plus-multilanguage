public static class Solution
{
    /// <summary>
    /// Returns the product of the unit digits of two integers.
    /// The input is always valid.
    /// </summary>
    /// <param name="a">The first integer.</param>
    /// <param name="b">The second integer.</param>
    /// <returns>The product of the unit digits of <paramref name="a"/> and <paramref name="b"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.Multiply(148, 412)   // returns 16
    /// Solution.Multiply(19, 28)     // returns 72
    /// Solution.Multiply(2020, 1851) // returns 0
    /// Solution.Multiply(14, -15)    // returns 20
    /// </code>
    /// </example>
    public static long Multiply(long a, long b)
    {
        return Math.Abs(a % 10) * Math.Abs(b % 10);
    }
}
