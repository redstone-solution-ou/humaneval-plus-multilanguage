public static class Solution
{
    /// <summary>
    /// Computes the derivative of a polynomial.
    /// </summary>
    /// <param name="xs">
    /// The coefficients of the polynomial, in order of increasing degree:
    /// xs[0] + xs[1] * x + xs[2] * x^2 + ...
    /// </param>
    /// <returns>The coefficients of the derivative of this polynomial, in the same form.</returns>
    /// <example>
    /// <code>
    /// Solution.Derivative([3, 1, 2, 4, 5]) // returns [1, 4, 12, 20]
    /// Solution.Derivative([1, 2, 3])       // returns [2, 6]
    /// </code>
    /// </example>
    public static double[] Derivative(double[] xs)
    {
        if (xs.Length <= 1)
        {
            return [];
        }

        var result = new double[xs.Length - 1];
        for (int i = 1; i < xs.Length; i++)
        {
            result[i - 1] = i * xs[i];
        }

        return result;
    }
}
