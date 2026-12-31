static bool Close(double result, double expected)
{
    return result.Equals(expected)
        || Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected);
}

static string Show(List<double> values)
{
    if (values is null)
    {
        return "null";
    }
    return "[" + string.Join(", ", values.Select(x => x.ToString("R", System.Globalization.CultureInfo.InvariantCulture))) + "]";
}

static void Check(int c, List<double> numbers, List<double> expected)
{
    List<double> result = Solution.GetPositive(numbers);
    bool ok = result is not null && result.Count == expected.Count;
    for (int i = 0; ok && i < expected.Count; i++)
    {
        ok = Close(result[i], expected[i]);
    }
    if (!ok)
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
