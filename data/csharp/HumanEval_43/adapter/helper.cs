static void Check(int c, long[] numbers, bool expected)
{
    bool result = Solution.PairsSumToZero(numbers);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
