static void Check(int c, long n, List<double> expected)
{
    List<double> result = Solution.Tri(n);
    if (!Matches(result, expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static bool Matches(List<double> result, List<double> expected)
{
    if (result is null || result.Count != expected.Count)
    {
        return false;
    }
    for (int i = 0; i < expected.Count; i++)
    {
        if (!(Math.Abs(result[i] - expected[i]) <= 1e-06 + 1e-7 * Math.Abs(expected[i])))
        {
            return false;
        }
    }
    return true;
}

static string Show(List<double> values) =>
    values is null ? "null" : "[" + string.Join(", ", values) + "]";
