public static class Test
{
    private static double Evaluate(List<long> xs, double x)
    {
        double sum = 0.0;
        for (int i = 0; i < xs.Count; i++)
        {
            sum += xs[i] * Math.Pow(x, i);
        }
        return sum;
    }

    public static void Check(int c, List<long> xs, double expected)
    {
        double actual = Solution.FindZero(new List<long>(xs));
        double residual = Evaluate(xs, actual);
        // The negated comparison also rejects NaN.
        bool small = Math.Abs(residual) <= 1e-4;
        bool bracketed = false;
        if (!small && !double.IsNaN(actual) && !double.IsInfinity(actual))
        {
            // A zero lies within d of the result when the sum changes sign (or is 0) around it.
            double d = 1e-6 * Math.Max(1.0, Math.Abs(actual));
            double below = Evaluate(xs, actual - d);
            double above = Evaluate(xs, actual + d);
            bracketed = below == 0.0 || above == 0.0
                || (below < 0.0 && above > 0.0) || (below > 0.0 && above < 0.0);
        }
        if (!small && !bracketed)
        {
            throw new Exception(
                $"case {c}: FindZero([{string.Join(", ", xs)}]) returned {actual}, where the sum of the terms is {residual}; expected a zero, for example {expected}");
        }
    }
}
