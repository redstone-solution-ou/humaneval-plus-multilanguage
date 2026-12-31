using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Returns the product of the odd digits of a positive integer,
    /// or 0 if all of its digits are even.
    /// </summary>
    /// <param name="n">A positive integer.</param>
    /// <returns>The product of the odd decimal digits of <paramref name="n"/>, or 0 if there are none.</returns>
    /// <example>
    /// <code>
    /// Solution.Digits(1)   // 1
    /// Solution.Digits(4)   // 0
    /// Solution.Digits(235) // 15
    /// </code>
    /// </example>
    public static BigInteger Digits(BigInteger n)
    {
        BigInteger product = BigInteger.One;
        bool hasOdd = false;

        while (n > 0)
        {
            n = BigInteger.DivRem(n, 10, out BigInteger digit);
            if (!digit.IsEven)
            {
                product *= digit;
                hasOdd = true;
            }
        }

        return hasOdd ? product : BigInteger.Zero;
    }
}
