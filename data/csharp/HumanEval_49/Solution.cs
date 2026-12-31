public static class Solution
{
    /// <summary>
    /// Returns 2^n modulo p (be aware of numerics).
    /// </summary>
    /// <example>
    /// <code>
    /// Solution.ModP(3, 5)      // 3
    /// Solution.ModP(1101, 101) // 2
    /// Solution.ModP(0, 101)    // 1
    /// Solution.ModP(3, 11)     // 8
    /// Solution.ModP(100, 101)  // 1
    /// </code>
    /// </example>
    public static long ModP(long n, long p)
    {
        long result = 1 % p;
        long power = 2 % p;
        while (n > 0)
        {
            if ((n & 1) == 1)
            {
                result = MultiplyMod(result, power, p);
            }

            power = MultiplyMod(power, power, p);
            n >>= 1;
        }

        return result;
    }

    // The 128-bit product cannot overflow for 64-bit factors.
    private static long MultiplyMod(long a, long b, long modulus) =>
        (long)((Int128)a * b % modulus);
}
