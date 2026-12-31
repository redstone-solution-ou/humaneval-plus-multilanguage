static void Check(int c, double[] xs, double[] expected)
{
    double[] result = Solution.Derivative(xs);
    bool ok = result != null && result.Length == expected.Length;
    for (int i = 0; ok && i < expected.Length; i++)
    {
        ok = Close(result[i], expected[i]);
    }

    if (!ok)
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static bool Close(double result, double expected)
{
    return result == expected || Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected);
}

static string Show(double[] values)
{
    return values == null
        ? "null"
        : "[" + string.Join(", ", values.Select(v => v.ToString("R", System.Globalization.CultureInfo.InvariantCulture))) + "]";
}
