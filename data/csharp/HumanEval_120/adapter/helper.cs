static string Show(long[] values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}

static void Check(int c, long[] arr, long k, long[] expected)
{
    long[] result = Solution.Maximum(arr, k);
    bool ok = result is not null && result.Length == expected.Length;
    for (int i = 0; ok && i < expected.Length; i++)
    {
        ok = result[i] == expected[i];
    }
    if (!ok)
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
