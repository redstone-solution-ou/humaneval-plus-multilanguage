using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Determines whether the integer <paramref name="a"/> is the cube of some integer.
    /// </summary>
    /// <param name="a">The integer to test. It can be negative, and the input is always valid.</param>
    /// <returns>
    /// <c>true</c> if <paramref name="a"/> is the cube of an integer; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// IsCube(1)   // true
    /// IsCube(2)   // false
    /// IsCube(-1)  // true
    /// IsCube(64)  // true
    /// IsCube(0)   // true
    /// IsCube(180) // false
    /// </code>
    /// </example>
    public static bool IsCube(BigInteger a)
    {
        // The sign does not matter: (-r)^3 == -(r^3).
        BigInteger n = BigInteger.Abs(a);

        // Binary search for the cube root, which is at most 2^(bits / 3 + 1).
        BigInteger low = BigInteger.Zero;
        BigInteger high = BigInteger.One << (int)(n.GetBitLength() / 3 + 1);

        while (low <= high)
        {
            BigInteger mid = (low + high) >> 1;
            int order = (mid * mid * mid).CompareTo(n);

            if (order == 0)
            {
                return true;
            }

            if (order < 0)
            {
                low = mid + 1;
            }
            else
            {
                high = mid - 1;
            }
        }

        return false;
    }
}
