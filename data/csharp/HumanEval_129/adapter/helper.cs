public static class Test
{
    public static void Check(int c, long[][] grid, long k, long[] expected)
    {
        long[] result = Solution.MinPath(grid, k);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Format(result)}, expected {Format(expected)}");
        }
    }

    private static string Format(long[] values)
    {
        return values is null ? "null" : "[" + string.Join(", ", values) + "]";
    }
}
