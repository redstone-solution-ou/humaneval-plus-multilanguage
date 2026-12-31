using System.Numerics;

static void Check<T>(int c, List<T> items, List<T> expected) where T : IComparable<T>
{
    List<T> result = Solution.Unique(items);
    if (result is null || !result.SequenceEqual(expected))
    {
        Fail(c, result, expected);
    }
}

static void Check(int c, List<double> items, List<double> expected)
{
    List<double> result = Solution.Unique(items);
    if (result is null || result.Count != expected.Count)
    {
        Fail(c, result, expected);
        return;
    }
    for (int i = 0; i < expected.Count; i++)
    {
        bool close = result[i].Equals(expected[i])
            || Math.Abs(result[i] - expected[i]) <= 1e-06 + 1e-7 * Math.Abs(expected[i]);
        if (!close)
        {
            Fail(c, result, expected);
        }
    }
}

static void Fail<T>(int c, List<T> result, List<T> expected)
{
    string actual = result is null ? "null" : "[" + string.Join(", ", result) + "]";
    throw new Exception($"case {c}: got {actual}, expected [{string.Join(", ", expected)}]");
}
