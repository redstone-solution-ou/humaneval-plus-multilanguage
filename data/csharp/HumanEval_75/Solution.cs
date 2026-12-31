public static class Solution
{
    /// <summary>
    /// Determines whether the given number is the product of exactly three prime numbers.
    /// The primes do not have to be distinct.
    /// </summary>
    /// <param name="a">The number to check. It is less than 100, and it can be negative.</param>
    /// <returns>
    /// <c>true</c> if <paramref name="a"/> is the product of three primes; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.IsMultiplyPrime(30) // returns true, because 30 = 2 * 3 * 5
    /// </code>
    /// </example>
    public static bool IsMultiplyPrime(long a)
    {
        return a > 1 && CountPrimeFactors(a) == 3;
    }

    // Counts the prime factors of n (n > 1), with multiplicity.
    private static int CountPrimeFactors(long n)
    {
        int count = 0;
        for (long p = 2; p <= n / p; p++)
        {
            while (n % p == 0)
            {
                n /= p;
                count++;
            }
        }

        return n > 1 ? count + 1 : count;
    }
}
