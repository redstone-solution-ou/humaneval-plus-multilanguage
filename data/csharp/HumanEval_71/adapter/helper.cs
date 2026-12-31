static class Test
{
    public static void Check(int c, double sideA, double sideB, double sideC, double expected)
    {
        double result = Solution.TriangleArea(sideA, sideB, sideC);
        // The negated comparison also rejects NaN.
        if (!(Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected)))
        {
            throw new Exception(FormattableString.Invariant($"case {c}: got {result}, expected {expected}"));
        }
    }
}
