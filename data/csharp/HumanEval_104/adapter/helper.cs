public static class Test
{
    public static void Check(int c, List<long> numbers, List<long> expected)
    {
        List<long> result = Solution.UniqueDigits(numbers);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Format(result)}, expected {Format(expected)}");
        }
    }

    private static string Format(List<long> values)
    {
        return values is null ? "null" : "[" + string.Join(", ", values) + "]";
    }
}
