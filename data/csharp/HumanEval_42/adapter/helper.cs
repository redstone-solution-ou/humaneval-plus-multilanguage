static void Check(int c, List<long> numbers, List<long> expected)
{
    List<long> result = Solution.IncrList(numbers);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static void Check(int c, List<double> numbers, List<double> expected)
{
    List<double> result = Solution.IncrList(numbers);
    bool ok = result is not null && result.Count == expected.Count;
    for (int i = 0; ok && i < expected.Count; i++)
    {
        ok = Math.Abs(result[i] - expected[i]) <= 1e-06 + 1e-7 * Math.Abs(expected[i]);
    }
    if (!ok)
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show<T>(List<T> values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}
