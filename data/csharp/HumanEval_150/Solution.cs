public static class Solution
{
    /// <summary>
    /// Returns the value of <paramref name="x"/> if <paramref name="n"/> is a prime number,
    /// and the value of <paramref name="y"/> otherwise.
    /// </summary>
    /// <param name="n">The number to test for primality.</param>
    /// <param name="x">The value to return when <paramref name="n"/> is prime.</param>
    /// <param name="y">The value to return when <paramref name="n"/> is not prime.</param>
    /// <returns><paramref name="x"/> if <paramref name="n"/> is prime; otherwise <paramref name="y"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.XOrY(7, 34, 12) // returns 34
    /// Solution.XOrY(15, 8, 5)  // returns 5
    /// </code>
    /// </example>
    public static long XOrY(long n, long x, long y)
    {
        return IsPrime(n) ? x : y;
    }

    private static bool IsPrime(long n)
    {
        if (n < 2)
        {
            return false;
        }

        for (long d = 2; d <= n / d; d++)
        {
            if (n % d == 0)
            {
                return false;
            }
        }

        return true;
    }
}
