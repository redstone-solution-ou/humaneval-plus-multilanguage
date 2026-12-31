static void Check(int c, List<long> l, List<long> expected)
{
    var result = Solution.SortEven(l);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static void Check(int c, List<double> l, List<double> expected)
{
    var result = Solution.SortEven(l);
    if (result is null
        || result.Count != expected.Count
        || !result.Zip(expected).All(p => Close(p.First, p.Second)))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static bool Close(double result, double expected)
{
    return result.Equals(expected)
        || Math.Abs(result - expected) <= 1e-06 + 1e-7 * Math.Abs(expected);
}

static string Show<T>(List<T> items)
{
    return items is null ? "null" : "[" + string.Join(", ", items) + "]";
}
