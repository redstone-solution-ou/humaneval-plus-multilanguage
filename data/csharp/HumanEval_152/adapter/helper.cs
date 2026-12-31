public static class Test
{
    public static void Check(int c, long[] game, long[] guess, long[] expected)
    {
        long[] result = Solution.Compare(game, guess);
        if (result is null || !result.AsSpan().SequenceEqual(expected))
        {
            string shown = result is null ? "null" : "[" + string.Join(", ", result) + "]";
            throw new Exception($"case {c}: got {shown}, expected [{string.Join(", ", expected)}]");
        }
    }
}
