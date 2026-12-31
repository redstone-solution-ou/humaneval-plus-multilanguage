using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Computes the Brazilian factorial of <paramref name="n"/>, which is defined as:
    /// <code>
    /// BrazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
    /// </code>
    /// where n &gt; 0.
    /// </summary>
    /// <param name="n">A positive integer.</param>
    /// <returns>The special factorial of <paramref name="n"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.SpecialFactorial(4) // returns 288
    /// </code>
    /// </example>
    public static BigInteger SpecialFactorial(long n)
    {
        BigInteger factorial = BigInteger.One;
        BigInteger result = BigInteger.One;
        for (long i = 1; i <= n; i++)
        {
            factorial *= i;
            result *= factorial;
        }
        return result;
    }
}
