public static class Solution
{
    /// <summary>
    /// Evaluates the polynomial with coefficients <paramref name="xs"/> at point <paramref name="x"/>.
    /// </summary>
    /// <returns>xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n</returns>
    public static double Poly(List<long> xs, double x)
    {
        double sum = 0.0;
        for (int i = 0; i < xs.Count; i++)
        {
            sum += xs[i] * Math.Pow(x, i);
        }
        return sum;
    }

    /// <summary>
    /// Finds a zero of a polynomial: a value x such that Poly(xs, x) = 0.
    /// Returns only one zero, even if there are many.
    /// </summary>
    /// <param name="xs">
    /// The coefficients of the polynomial, starting with the constant term.
    /// The list always has an even number of coefficients, and its last coefficient
    /// (the one of the highest power) is not zero, which guarantees that a solution exists.
    /// </param>
    /// <returns>A value x at which the polynomial is zero.</returns>
    /// <example>
    /// <code>
    /// Math.Round(Solution.FindZero([1, 2]), 2)           // -0.5, f(x) = 1 + 2x
    /// Math.Round(Solution.FindZero([-6, 11, -6, 1]), 2)  // 1.0, (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
    /// </code>
    /// </example>
    public static double FindZero(List<long> xs)
    {
        throw new NotImplementedException();
    }
}
