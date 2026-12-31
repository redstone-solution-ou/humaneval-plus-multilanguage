static void Check(int c, List<object> numbers, long expected)
{
    long result = Solution.DoubleTheDifference(numbers);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
