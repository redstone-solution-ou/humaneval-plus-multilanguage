using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Returns the number of elements of <paramref name="arr"/> whose sum of digits is greater than 0.
    /// If a number is negative, then its first signed digit is negative:
    /// for example, -123 has the signed digits -1, 2, and 3.
    /// </summary>
    /// <param name="arr">The integers to examine.</param>
    /// <returns>The number of elements whose sum of signed digits is greater than 0.</returns>
    /// <example>
    /// <code>
    /// CountNums([]) // returns 0
    /// CountNums([-1, 11, -11]) // returns 1
    /// CountNums([1, 1, 2]) // returns 3
    /// </code>
    /// </example>
    public static long CountNums(BigInteger[] arr)
    {
        return arr.LongCount(n => SignedDigitSum(n) > 0);
    }

    private static long SignedDigitSum(BigInteger n)
    {
        string digits = BigInteger.Abs(n).ToString();
        long sum = 0;
        foreach (char d in digits)
        {
            sum += d - '0';
        }

        // The first digit of a negative number counts as negative.
        return n.Sign < 0 ? sum - 2 * (digits[0] - '0') : sum;
    }
}
