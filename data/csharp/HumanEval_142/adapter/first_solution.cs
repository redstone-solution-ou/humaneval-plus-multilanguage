using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Transforms the entries of a list of integers according to their zero-based index,
    /// and returns the sum of all the resulting entries.
    /// </summary>
    /// <remarks>
    /// <list type="bullet">
    /// <item><description>An entry whose index is a multiple of 3 is squared.</description></item>
    /// <item><description>An entry whose index is a multiple of 4 and not a multiple of 3 is cubed.</description></item>
    /// <item><description>An entry whose index is not a multiple of 3 or 4 is left unchanged.</description></item>
    /// </list>
    /// The result can exceed the range of <see cref="long"/>, so it is returned as a
    /// <see cref="BigInteger"/>. The input list is not modified.
    /// </remarks>
    /// <param name="numbers">The list of integers. It may be empty.</param>
    /// <returns>The sum of all the transformed entries, or 0 for an empty list.</returns>
    /// <example>
    /// <code>
    /// Solution.SumSquares([1, 2, 3])            // returns 6
    /// Solution.SumSquares([])                   // returns 0
    /// Solution.SumSquares([-1, -5, 2, -1, -5])  // returns -126
    /// </code>
    /// </example>
    public static BigInteger SumSquares(IReadOnlyList<long> numbers)
    {
        BigInteger sum = BigInteger.Zero;
        for (int i = 0; i < numbers.Count; i++)
        {
            BigInteger value = numbers[i];
            if (i % 3 == 0)
            {
                sum += value * value;
            }
            else if (i % 4 == 0)
            {
                sum += value * value * value;
            }
            else
            {
                sum += value;
            }
        }

        return sum;
    }
}
