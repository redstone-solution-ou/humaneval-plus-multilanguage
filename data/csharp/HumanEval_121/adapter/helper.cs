static void Check(int c, long[] numbers, long expected)
{
    long result = Solution.SumOddElementsAtEvenPositions(numbers);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
