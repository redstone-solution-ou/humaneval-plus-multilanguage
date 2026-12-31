static class Test
{
    static string Show(long? value) => value is null ? "null" : value.Value.ToString();

    public static void Check(int c, long[] numbers, (long?, long?) expected)
    {
        (long?, long?) result = Solution.LargestSmallestIntegers(numbers);
        if (result.Item1 != expected.Item1 || result.Item2 != expected.Item2)
        {
            throw new Exception(
                $"case {c}: got ({Show(result.Item1)}, {Show(result.Item2)}), " +
                $"expected ({Show(expected.Item1)}, {Show(expected.Item2)})");
        }
    }
}
