static string Show(long[] values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}

static void Check(int c, long[] array, long[] expected)
{
    long[] result = Solution.SortArray(array);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
