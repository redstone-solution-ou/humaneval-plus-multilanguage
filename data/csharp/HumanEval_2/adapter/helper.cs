static void Check(int c, double number, double expected)
{
    double result = Solution.TruncateNumber(number);
    if (!(Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected)))
    {
        throw new Exception(FormattableString.Invariant($"case {c}: got {result:R}, expected {expected:R}"));
    }
}
