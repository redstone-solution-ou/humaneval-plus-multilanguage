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
        // Newton's method from 0 finds a zero near the origin, where the doubles are precise.
        var derivative = new List<long>();
        for (int i = 1; i < xs.Count; i++)
        {
            derivative.Add(xs[i] * i);
        }
        double guess = 0.0;
        for (int step = 0; step < 1000; step++)
        {
            double value = Poly(xs, guess);
            if (Math.Abs(value) < 1e-5)
            {
                return guess;
            }
            double next = guess - value / Poly(derivative, guess);
            if (double.IsNaN(next) || double.IsInfinity(next))
            {
                break;
            }
            guess = next;
        }
        if (Math.Abs(Poly(xs, guess)) <= 1e-4)
        {
            return guess;
        }

        // Fallback: bisection. Widen the interval until the polynomial changes sign on it.
        double begin = -1.0;
        double end = 1.0;
        double atBegin = Poly(xs, begin);
        double atEnd = Poly(xs, end);
        while (Math.Sign(atBegin) * Math.Sign(atEnd) > 0)
        {
            begin *= 2.0;
            end *= 2.0;
            atBegin = Poly(xs, begin);
            atEnd = Poly(xs, end);
        }

        // Keep the point with the smallest residual.
        double best = begin;
        double bestResidual = Math.Abs(atBegin);
        if (Math.Abs(atEnd) < bestResidual)
        {
            best = end;
            bestResidual = Math.Abs(atEnd);
        }

        // Bisect until an exact zero, or until no double is left between the bounds.
        int beginSign = Math.Sign(atBegin);
        while (bestResidual > 0.0)
        {
            double center = begin + (end - begin) / 2.0;
            if (center <= begin || center >= end)
            {
                break;
            }

            double atCenter = Poly(xs, center);
            if (Math.Abs(atCenter) < bestResidual)
            {
                best = center;
                bestResidual = Math.Abs(atCenter);
            }

            if (Math.Sign(atCenter) == beginSign)
            {
                begin = center;
            }
            else
            {
                end = center;
            }
        }
        return best;
    }
}
