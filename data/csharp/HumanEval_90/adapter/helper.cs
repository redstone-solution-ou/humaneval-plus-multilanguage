static void Check(int c, List<long> numbers, long? expected)
{
    long? result = Solution.NextSmallest(numbers);
    if (result != expected)
    {
        string resultText = result?.ToString() ?? "null";
        string expectedText = expected?.ToString() ?? "null";
        throw new Exception($"case {c}: got {resultText}, expected {expectedText}");
    }
}
