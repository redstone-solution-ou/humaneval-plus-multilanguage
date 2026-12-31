public static class Test
{
    public static void Check(int c, List<List<long>> lst, long x, List<(long Row, long Column)> expected)
    {
        List<(long Row, long Column)> result = Solution.GetRow(lst, x);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Format(result)}, expected {Format(expected)}");
        }
    }

    private static string Format(IEnumerable<(long Row, long Column)> items)
    {
        return items is null ? "null" : "[" + string.Join(", ", items) + "]";
    }
}
