static class Test
{
    static string Show(List<long>? items)
    {
        return items is null ? "null" : "[" + string.Join(", ", items) + "]";
    }

    public static void Check(int c, List<object?> values, List<long> expected)
    {
        List<long>? result = Solution.FilterIntegers(values);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }
}
