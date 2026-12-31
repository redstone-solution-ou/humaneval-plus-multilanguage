using System.Globalization;

public static class Test
{
    static bool Close(double result, double expected)
    {
        if (result.Equals(expected))
        {
            return true;
        }
        if (!double.IsFinite(result) || !double.IsFinite(expected))
        {
            return false;
        }
        return Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected);
    }

    static string Show(double value) => value.ToString("R", CultureInfo.InvariantCulture);

    public static void Check(int c, double a, double h, double expected)
    {
        double result = Solution.TriangleArea(a, h);
        if (!Close(result, expected))
        {
            throw new Exception($"case {c}: TriangleArea({Show(a)}, {Show(h)}) returned {Show(result)}, expected {Show(expected)}");
        }
    }
}
