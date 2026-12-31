static class Test
{
    public static void Check(int c, List<double> numbers, double expected)
    {
        double result = Solution.MaxElement(numbers);
        bool ok = result == expected
            || Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected);
        if (!ok)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
