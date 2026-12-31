public static class Solution
{
    /// <summary>
    /// Returns the <paramref name="n"/>-th number that is both a Fibonacci number and prime.
    /// </summary>
    /// <param name="n">The 1-based position of the number, from 1 to 12.</param>
    /// <returns>The <paramref name="n"/>-th prime Fibonacci number.</returns>
    /// <example>
    /// <code>
    /// Solution.PrimeFib(1) // returns 2
    /// Solution.PrimeFib(2) // returns 3
    /// Solution.PrimeFib(3) // returns 5
    /// Solution.PrimeFib(4) // returns 13
    /// Solution.PrimeFib(5) // returns 89
    /// </code>
    /// </example>
    public static long PrimeFib(long n)
    {
        ArgumentOutOfRangeException.ThrowIfLessThan(n, 1L);

        long previous = 1;
        long current = 2;
        long found = 0;
        while (true)
        {
            if (IsPrime((ulong)current) && ++found == n)
            {
                return current;
            }

            (previous, current) = (current, checked(previous + current));
        }
    }

    // Miller-Rabin test; these bases make it deterministic for all 64-bit integers.
    private static bool IsPrime(ulong value)
    {
        if (value < 2)
        {
            return false;
        }

        ulong[] bases = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37];
        foreach (ulong p in bases)
        {
            if (value % p == 0)
            {
                return value == p;
            }
        }

        ulong d = value - 1;
        int shifts = 0;
        while (d % 2 == 0)
        {
            d /= 2;
            shifts++;
        }

        foreach (ulong b in bases)
        {
            ulong x = PowMod(b, d, value);
            if (x == 1 || x == value - 1)
            {
                continue;
            }

            bool composite = true;
            for (int i = 1; i < shifts; i++)
            {
                x = MulMod(x, x, value);
                if (x == value - 1)
                {
                    composite = false;
                    break;
                }
            }

            if (composite)
            {
                return false;
            }
        }

        return true;
    }

    private static ulong MulMod(ulong a, ulong b, ulong modulus) =>
        (ulong)((UInt128)a * b % modulus);

    private static ulong PowMod(ulong value, ulong exponent, ulong modulus)
    {
        ulong result = 1;
        value %= modulus;
        while (exponent > 0)
        {
            if ((exponent & 1) == 1)
            {
                result = MulMod(result, value, modulus);
            }

            value = MulMod(value, value, modulus);
            exponent >>= 1;
        }

        return result;
    }
}
