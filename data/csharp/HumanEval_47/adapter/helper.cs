static void Check(int c, List<double> numbers, double expected)
{
    double result = Solution.Median(numbers);
    if (!(Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected)))
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
