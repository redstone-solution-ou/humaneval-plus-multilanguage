static class Test
{
    static bool Close(double result, double expected)
    {
        return result == expected
            || Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected);
    }

    public static void Check(int c, double[] numbers, (double, double) expected)
    {
        (double, double) result = Solution.FindClosestElements(numbers);
        if (!Close(result.Item1, expected.Item1) || !Close(result.Item2, expected.Item2))
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
