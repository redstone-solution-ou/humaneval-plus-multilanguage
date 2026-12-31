static string Show(string[] items)
{
    return items is null
        ? "null"
        : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
}

static void Check(int c, long[] arr, string[] expected)
{
    string[] result = Solution.ByLength(arr);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
