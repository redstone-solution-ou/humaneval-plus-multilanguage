using System.Globalization;

static class Test
{
    static bool Close(double result, double expected)
    {
        return result.Equals(expected)
            || Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected) && double.IsFinite(expected);
    }

    static string Show(double value)
    {
        return value.ToString("R", CultureInfo.InvariantCulture);
    }

    public static void Check(int c, double[] numbers, double expected)
    {
        double result = Solution.MeanAbsoluteDeviation(numbers);
        if (!Close(result, expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }
}
