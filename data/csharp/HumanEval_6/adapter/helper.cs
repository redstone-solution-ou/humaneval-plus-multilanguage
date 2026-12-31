static class Test
{
    static string Show(List<long> values)
    {
        return values is null ? "null" : "[" + string.Join(", ", values) + "]";
    }

    public static void Check(int c, string parenString, List<long> expected)
    {
        List<long> result = Solution.ParseNestedParens(parenString);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }
}
