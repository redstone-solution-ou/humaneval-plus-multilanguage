using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Counts the even and the odd decimal digits of an integer.
    /// The sign of the number is ignored.
    /// </summary>
    /// <param name="num">The integer whose digits are counted.</param>
    /// <returns>A tuple with the number of even digits and the number of odd digits, in that order.</returns>
    /// <example>
    /// <code>
    /// Solution.EvenOddCount(-12) // returns (1, 1)
    /// Solution.EvenOddCount(123) // returns (1, 2)
    /// </code>
    /// </example>
    public static (long Even, long Odd) EvenOddCount(BigInteger num)
    {
        long even = 0;
        long odd = 0;

        foreach (char digit in BigInteger.Abs(num).ToString())
        {
            if ((digit - '0') % 2 == 0)
            {
                even++;
            }
            else
            {
                odd++;
            }
        }

        return (even, odd);
    }
}
