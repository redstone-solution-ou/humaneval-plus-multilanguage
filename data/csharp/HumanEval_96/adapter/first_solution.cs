public static class Solution
{
    /// <summary>
    /// Returns all the prime numbers that are strictly less than <paramref name="n"/>, in ascending order.
    /// </summary>
    /// <param name="n">A non-negative integer: the exclusive upper bound.</param>
    /// <returns>The list of the primes less than <paramref name="n"/>, which is empty if there are none.</returns>
    /// <example>
    /// <code>
    /// CountUpTo(5)  => [2, 3]
    /// CountUpTo(11) => [2, 3, 5, 7]
    /// CountUpTo(0)  => []
    /// CountUpTo(20) => [2, 3, 5, 7, 11, 13, 17, 19]
    /// CountUpTo(1)  => []
    /// CountUpTo(18) => [2, 3, 5, 7, 11, 13, 17]
    /// </code>
    /// </example>
    public static List<long> CountUpTo(long n)
    {
        var primes = new List<long>();
        for (long candidate = 2; candidate < n; candidate++)
        {
            if (IsPrime(candidate, primes))
            {
                primes.Add(candidate);
            }
        }
        return primes;
    }

    // Requires that smallerPrimes holds all the primes less than candidate, in ascending order.
    private static bool IsPrime(long candidate, List<long> smallerPrimes)
    {
        foreach (long prime in smallerPrimes)
        {
            if (prime * prime > candidate)
            {
                break;
            }
            if (candidate % prime == 0)
            {
                return false;
            }
        }
        return true;
    }
}
