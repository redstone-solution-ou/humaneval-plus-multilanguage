public static class Solution
{
    /// <summary>
    /// Returns the largest prime factor of <paramref name="n"/>.
    /// Assume that <paramref name="n"/> is greater than 1 and is not a prime.
    /// </summary>
    /// <example>
    /// <code>
    /// Solution.LargestPrimeFactor(13195) // returns 29
    /// Solution.LargestPrimeFactor(2048)  // returns 2
    /// </code>
    /// </example>
    public static long LargestPrimeFactor(long n)
    {
        long largest = 1;
        for (long factor = 2; factor <= n / factor; factor++)
        {
            while (n % factor == 0)
            {
                largest = factor;
                n /= factor;
            }
        }

        // Any remainder above 1 is a prime that is at least as large as the factors found so far.
        return n > 1 ? n : largest;
    }
}
