static class Test
{
    public static void Check(int c, List<long> numbers, List<long> expected)
    {
        List<long> result = Solution.RemoveDuplicates(numbers);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }

    static string Show(List<long> values)
    {
        return values is null ? "null" : "[" + string.Join(", ", values) + "]";
    }
}
