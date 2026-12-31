using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Determines whether <paramref name="x"/> is a simple power of <paramref name="n"/>,
    /// that is, whether there is a non-negative integer <c>k</c> such that <c>n</c> raised
    /// to the power <c>k</c> equals <c>x</c>.
    /// </summary>
    /// <param name="x">The number to test. It can be zero or negative.</param>
    /// <param name="n">The base of the power. It can be zero or negative.</param>
    /// <returns>
    /// <c>true</c> if <paramref name="x"/> is a simple power of <paramref name="n"/>;
    /// otherwise, <c>false</c>.
    /// </returns>
    /// <remarks>
    /// Any base raised to the power 0 is 1, including the base 0.
    /// </remarks>
    /// <example>
    /// <code>
    /// IsSimplePower(1, 4) // true
    /// IsSimplePower(2, 2) // true
    /// IsSimplePower(8, 2) // true
    /// IsSimplePower(3, 2) // false
    /// IsSimplePower(3, 1) // false
    /// IsSimplePower(5, 3) // false
    /// </code>
    /// </example>
    public static bool IsSimplePower(BigInteger x, BigInteger n)
    {
        if (x.IsOne)
        {
            return true;
        }

        // The powers of 0, 1 and -1 do not grow, so only n itself is left to compare.
        if (BigInteger.Abs(n) <= BigInteger.One)
        {
            return x == n;
        }

        BigInteger limit = BigInteger.Abs(x);
        BigInteger power = n;
        while (BigInteger.Abs(power) < limit)
        {
            power *= n;
        }

        // A power with the same magnitude but the opposite sign is not a match, and
        // no other power of n has this magnitude.
        return power == x;
    }
}
