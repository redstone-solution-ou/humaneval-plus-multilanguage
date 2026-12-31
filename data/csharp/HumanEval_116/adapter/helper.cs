static void Check(int c, long[] arr, long[] expected)
{
    long[] result = Solution.SortArray(arr);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show(long[] values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}
