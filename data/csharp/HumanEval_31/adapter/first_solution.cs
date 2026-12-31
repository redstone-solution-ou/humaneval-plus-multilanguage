public static class Solution
{
    /// <summary>
    /// Returns <c>true</c> if the given number is prime, and <c>false</c> otherwise.
    /// </summary>
    /// <param name="n">The number to test. It can be zero or negative.</param>
    /// <returns><c>true</c> if <paramref name="n"/> is prime; otherwise, <c>false</c>.</returns>
    /// <example>
    /// <code>
    /// Solution.IsPrime(6)     // false
    /// Solution.IsPrime(101)   // true
    /// Solution.IsPrime(11)    // true
    /// Solution.IsPrime(13441) // true
    /// Solution.IsPrime(61)    // true
    /// Solution.IsPrime(4)     // false
    /// Solution.IsPrime(1)     // false
    /// </code>
    /// </example>
    public static bool IsPrime(long n)
    {
        if (n < 2)
        {
            return false;
        }

        if (n < 4)
        {
            return true;
        }

        if (n % 2 == 0)
        {
            return false;
        }

        // Comparing with n / divisor avoids the overflow of divisor * divisor.
        for (long divisor = 3; divisor <= n / divisor; divisor += 2)
        {
            if (n % divisor == 0)
            {
                return false;
            }
        }

        return true;
    }
}
