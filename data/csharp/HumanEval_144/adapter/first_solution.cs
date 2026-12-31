using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Determines whether the product of two fractions, <paramref name="x"/> * <paramref name="n"/>,
    /// evaluates to a whole number.
    /// </summary>
    /// <remarks>
    /// Both <paramref name="x"/> and <paramref name="n"/> are string representations of a fraction in the
    /// format <c>numerator/denominator</c>, where both the numerator and the denominator are positive whole
    /// numbers. You can assume that both are valid fractions and do not have zero as the denominator.
    /// </remarks>
    /// <param name="x">The first fraction.</param>
    /// <param name="n">The second fraction.</param>
    /// <returns>
    /// <c>true</c> if <paramref name="x"/> * <paramref name="n"/> is a whole number; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.Simplify("1/5", "5/1")   // true
    /// Solution.Simplify("1/6", "2/1")   // false
    /// Solution.Simplify("7/10", "10/2") // false
    /// </code>
    /// </example>
    public static bool Simplify(string x, string n)
    {
        var (xNumerator, xDenominator) = ParseFraction(x);
        var (nNumerator, nDenominator) = ParseFraction(n);

        // The products can exceed 64 bits, so the arithmetic uses BigInteger.
        return (xNumerator * nNumerator % (xDenominator * nDenominator)).IsZero;
    }

    private static (BigInteger Numerator, BigInteger Denominator) ParseFraction(string fraction)
    {
        string[] parts = fraction.Split('/');
        return (BigInteger.Parse(parts[0]), BigInteger.Parse(parts[1]));
    }
}
