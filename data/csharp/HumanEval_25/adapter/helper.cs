public static class Test
{
    public static void Check(int c, long n, List<long> expected)
    {
        List<long> result = Solution.Factorize(n);
        if (result is null || !result.SequenceEqual(expected))
        {
            string shown = result is null ? "null" : "[" + string.Join(", ", result) + "]";
            throw new Exception($"case {c}: got {shown}, expected [{string.Join(", ", expected)}]");
        }
    }
}
