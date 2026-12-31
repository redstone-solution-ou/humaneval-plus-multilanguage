static void Check(int c, List<double> numbers, double threshold, bool expected)
{
    bool result = Solution.BelowThreshold(numbers, threshold);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
