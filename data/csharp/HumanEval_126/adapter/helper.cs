static class Test
{
    public static void Check(int c, long[] numbers, bool expected)
    {
        string input = string.Join(", ", numbers);
        bool result = Solution.IsSorted(numbers);
        if (result != expected)
        {
            throw new Exception($"case {c}: IsSorted([{input}]) returned {result}, expected {expected}");
        }
    }
}
