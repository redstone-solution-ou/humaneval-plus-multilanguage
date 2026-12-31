public static class Solution
{
    /// <summary>
    /// For a given number <paramref name="n"/>, finds the largest number that divides
    /// <paramref name="n"/> evenly and is smaller than <paramref name="n"/>.
    /// </summary>
    /// <example>
    /// <code>
    /// Solution.LargestDivisor(15) // 5
    /// </code>
    /// </example>
    public static long LargestDivisor(long n)
    {
        // The largest proper divisor is n divided by its smallest prime factor.
        for (long factor = 2; factor <= n / factor; factor++)
        {
            if (n % factor == 0)
            {
                return n / factor;
            }
        }

        return 1;
    }
}
