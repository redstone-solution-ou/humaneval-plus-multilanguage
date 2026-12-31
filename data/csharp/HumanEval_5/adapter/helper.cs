static class Test
{
    static string Show(List<long> values) =>
        values is null ? "null" : "[" + string.Join(", ", values) + "]";

    public static void Check(int c, List<long> numbers, long delimiter, List<long> expected)
    {
        List<long> result = Solution.Intersperse(numbers, delimiter);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }
}
