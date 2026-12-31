public static class Solution
{
    /// <summary>
    /// Returns the greatest common divisor of two integers <paramref name="a"/> and <paramref name="b"/>.
    /// </summary>
    /// <example>
    /// <code>
    /// GreatestCommonDivisor(3, 5)   // returns 1
    /// GreatestCommonDivisor(25, 15) // returns 5
    /// </code>
    /// </example>
    public static long GreatestCommonDivisor(long a, long b)
    {
        while (b != 0)
        {
            (a, b) = (b, a % b);
        }

        return Math.Abs(a);
    }
}
