using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Given a positive integer <paramref name="n"/>, returns the count of the
    /// <paramref name="n"/>-digit positive integers that start or end with 1.
    /// </summary>
    /// <param name="n">The number of digits, at least 1.</param>
    /// <returns>The count of the <paramref name="n"/>-digit positive integers that start or end with 1.</returns>
    public static BigInteger StartsOneEnds(long n)
    {
        if (n == 1)
        {
            return BigInteger.One;
        }

        // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
        return 18 * BigInteger.Pow(10, checked((int)(n - 2)));
    }
}
