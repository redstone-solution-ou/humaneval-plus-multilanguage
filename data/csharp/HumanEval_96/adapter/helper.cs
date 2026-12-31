static class Test
{
    public static void Check(int c, long n, List<long> expected)
    {
        List<long> result = Solution.CountUpTo(n);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: CountUpTo({n}) returned {Show(result)}, expected {Show(expected)}");
        }
    }

    private static string Show(List<long> values)
    {
        return values is null ? "null" : "[" + string.Join(", ", values) + "]";
    }
}
