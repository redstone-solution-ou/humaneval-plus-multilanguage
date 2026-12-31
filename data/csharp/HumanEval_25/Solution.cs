public static class Solution
{
    /// <summary>
    /// Returns the prime factors of the given integer, ordered from smallest to largest.
    /// Each factor is listed as many times as it appears in the factorization,
    /// so the product of all the factors is equal to <paramref name="n"/>.
    /// </summary>
    /// <param name="n">The integer to factorize.</param>
    /// <returns>The list of prime factors of <paramref name="n"/>, in ascending order.</returns>
    /// <example>
    /// <code>
    /// Factorize(8)  // => [2, 2, 2]
    /// Factorize(25) // => [5, 5]
    /// Factorize(70) // => [2, 5, 7]
    /// </code>
    /// </example>
    public static List<long> Factorize(long n)
    {
        var factors = new List<long>();
        for (long divisor = 2; divisor <= n / divisor; divisor++)
        {
            while (n % divisor == 0)
            {
                factors.Add(divisor);
                n /= divisor;
            }
        }

        if (n > 1)
        {
            factors.Add(n);
        }

        return factors;
    }
}
