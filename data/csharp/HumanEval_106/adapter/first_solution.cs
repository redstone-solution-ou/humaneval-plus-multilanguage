using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Returns a list of size <paramref name="n"/>, such that the value of the element at index i
    /// is the factorial of i if i is even, or the sum of the numbers from 1 to i otherwise.
    /// The index i starts from 1.
    /// The factorial of i is the product of the numbers from 1 to i (1 * 2 * ... * i).
    /// </summary>
    /// <param name="n">The size of the list; the list is empty when it is 0.</param>
    /// <returns>The list of the n values, in the order of i.</returns>
    /// <example>
    /// <code>
    /// Solution.F(5) // returns [1, 2, 6, 24, 15]
    /// </code>
    /// </example>
    public static List<BigInteger> F(long n)
    {
        var result = new List<BigInteger>();
        BigInteger factorial = BigInteger.One;
        BigInteger sum = BigInteger.Zero;
        for (long i = 1; i <= n; i++)
        {
            factorial *= i;
            sum += i;
            result.Add(i % 2 == 0 ? factorial : sum);
        }
        return result;
    }
}
